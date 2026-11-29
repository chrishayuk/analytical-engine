//! The data for the notebook "Before the Punched Card: How Powerful Was
//! Babbage's First Computer?": every run it shows, produced by the machines of
//! this repository (src/drum.rs, src/cardsets.rs, src/sketch.rs,
//! src/minsky.rs) and written as JSON. Nothing is computed by the page.
//!
//!     cargo run --release --example before_punched_card -- <commit> > before-punched-card.json
//!
//! Four parts:
//! - `matrix`: decks under seven dated configurations, accepted or refused
//!   (with the reason), results, how each run ended, steps and cycles;
//! - `media`: one table run on the drums of March 1836 (counted in drum
//!   steps) and as a first-card deck (the same steps followed by one return
//!   card, counted card by card), store after every step;
//! - `lever`: the July 1836 lever deck card time by card time, each card as it
//!   stands in the first set and as it acted, with the column it addressed;
//! - `counter`: a counter machine compiled by src/minsky.rs (`Trap1837`) with
//!   its unconditional return taken as the drum's recommencing: drum steps
//!   only (operations and repeated operations, counts read from the store),
//!   run under drums-1836-03 without Model D (it fails) and, as its first-card
//!   deck, with Model D (it is ended by a trap), store after every step.
//!
//! Endings are kept in their kinds: `stopped` (from outside, an observation
//! limit of the model), `failed` (an operation the mill cannot do), `halted`
//! (passing the last card), `ended` (the card sets exhausted, a modelling
//! choice), `trap` (Model D, a project assumption).

use babbage::cardsets::{self, AnyDeck, SetsDeck};
use babbage::drum::{self, Ending as DEnding, DRUM_DECKS, MEDIA};
use babbage::json::{obj, Json};
use babbage::minsky::{compile_with, simulate, Ending as MEnding, Ins, Layout};
use babbage::sketch::{self, Card, Deck, Op, Src, DECKS};
use std::collections::BTreeMap;

const HOLE: usize = 1 << 30;

trait CloneDeck {
    fn clone_deck(&self) -> Deck;
}

impl CloneDeck for Deck {
    fn clone_deck(&self) -> Deck {
        Deck {
            name: self.name.clone(),
            title: self.title.clone(),
            letters: self.letters.clone(),
            store: self.store.clone(),
            rows: self.rows.clone(),
            wheels: self.wheels,
            stop_results: self.stop_results,
            stop_cards: self.stop_cards,
            trap: self.trap,
            expect: self.expect.clone(),
            cards: self.cards.clone(),
        }
    }
}
const KEYS: &[&str] = &[
    "drum-1835",
    "drums-1836-02",
    "drums-1836-03",
    "cards-1836",
    "1836-07",
    "1836-07-L",
    "1837-12",
];

fn sign(o: &Op) -> &'static str {
    match o {
        Op::Add => "+",
        Op::Sub => "−",
        Op::Mul => "×",
        Op::Div => "÷",
    }
}

fn col(c: usize, holes: &[String]) -> String {
    if c >= HOLE {
        format!("@{}", holes.get(c - HOLE).cloned().unwrap_or_default())
    } else {
        format!("v{c}")
    }
}

fn src(s: &Src, holes: &[String]) -> String {
    match s {
        Src::Col(c) => col(*c, holes),
        Src::Num(n) => n.to_string(),
        Src::Letter(l) => l.clone(),
        Src::Row(r) => format!("row {r}"),
    }
}

fn card(c: &Card, holes: &[String]) -> String {
    match c {
        Card::Op { op, a, b, to } => format!(
            "{} {} {} > {}",
            sign(op),
            src(a, holes),
            src(b, holes),
            to.iter().map(|t| col(*t, holes)).collect::<Vec<_>>().join(", ")
        ),
        Card::Repeat { op, col: c, b, n } => {
            format!(
                "repeat {} {} {} times {}",
                sign(op),
                col(*c, holes),
                src(b, holes),
                src(n, holes)
            )
        }
        Card::Set(s) => format!("set {}", src(s, holes)),
        Card::Back { to, counted, .. } => format!(
            "back to card {} {}",
            to + 1,
            if *counted { "counted" } else { "always" }
        ),
        Card::BackIf { to, col: c, .. } => format!("back to card {} if v{c}", to + 1),
        Card::AheadIf { to, col: c, .. } => format!("ahead to card {} if v{c} zero", to + 1),
        Card::Result { col: c, .. } => format!("result {}", col(*c, holes)),
    }
}

fn values(v: &[babbage::algebra::Value]) -> Json {
    v.iter().map(|x| Json::from(x.to_string())).collect::<Vec<_>>().into()
}

fn store(s: &BTreeMap<usize, babbage::algebra::Value>) -> Json {
    Json::Obj(
        s.iter()
            .filter(|(_, v)| !v.is_zero())
            .map(|(c, v)| (format!("v{c}"), Json::from(v.to_string())))
            .collect(),
    )
}

fn ending(kind: &str, detail: String) -> Json {
    obj([("kind", kind.into()), ("detail", detail.into())])
}

fn medium(key: &str) -> &'static drum::Medium {
    MEDIA.iter().find(|m| m.key == key).unwrap()
}

fn config(key: &str) -> &'static sketch::Config {
    sketch::CONFIGS.iter().find(|c| c.key == key).unwrap()
}

enum D {
    Plain(Deck),
    Sets(SetsDeck),
}

fn drum_run(m: &drum::Medium, d: &Deck) -> Json {
    let r = drum::run(m, d).unwrap();
    let e = match r.ending {
        DEnding::Stopped(s) => ending("stopped", s),
        DEnding::Failed(s) => ending("failed", s),
    };
    obj([
        ("accepted", true.into()),
        ("ending", e),
        ("results", values(&r.outcome.results)),
        ("store", store(&r.outcome.store)),
        ("steps", r.steps.into()),
        ("cycles", r.cycles.into()),
    ])
}

fn run_one(key: &str, d: &D) -> Json {
    let any = match d {
        D::Plain(p) => AnyDeck::Plain(p),
        D::Sets(s) => AnyDeck::Sets(s),
    };
    let refusal = |e: String| obj([("accepted", false.into()), ("refusal", e.into())]);
    if let Err(e) = cardsets::accepts_by(key, any) {
        return refusal(e);
    }
    match d {
        D::Plain(p) if MEDIA.iter().any(|m| m.key == key) => drum_run(medium(key), p),
        // the card-set configurations run a plain deck as the first cards do
        D::Plain(p) if key.starts_with("1836-07") => drum_run(medium("cards-1836"), p),
        D::Plain(p) => {
            let (o, r) = sketch::run_partial(config(key), p, false);
            let e = match (&r, o.halted) {
                (Err(e), _) => ending("failed", e.clone()),
                (Ok(()), true) => ending("halted", "passed its last card".into()),
                (Ok(()), false) => ending("stopped", o.stopped.clone().unwrap_or_default()),
            };
            obj([
                ("accepted", true.into()),
                ("ending", e),
                ("results", values(&o.results)),
                ("store", store(&o.store)),
                ("cards", o.cards.into()),
                ("backings", o.backings.into()),
            ])
        }
        D::Sets(s) => {
            let r = cardsets::run(key, s).unwrap();
            let e = match r.ending {
                cardsets::Ending::Ended => ending("ended", "its card sets exhausted".into()),
                cardsets::Ending::Stopped(x) => ending("stopped", x),
                cardsets::Ending::Failed(x) => ending("failed", x),
            };
            obj([
                ("accepted", true.into()),
                ("ending", e),
                ("results", values(&r.outcome.results)),
                ("store", store(&r.outcome.store)),
                ("cardTimes", r.card_times.into()),
                ("blanks", r.blanks.into()),
                ("passes", r.passes.into()),
                ("calcs", r.calcs.into()),
            ])
        }
    }
}

const ADD: [Ins; 3] = [Ins::Dec(1, 1, 2), Ins::Inc(0, 0), Ins::Halt];

/// The compiled December 1837 trap deck, and the same steps without the
/// return card and without `Trap halts`: the drum (DrumTrap.lean `deck_drum37`).
fn counter_decks(regs: &[i64]) -> (String, Deck, Deck) {
    let text = compile_with("add", &ADD, regs, MEnding::Trap1837);
    let cards = sketch::read(&text).unwrap();
    let mut drum = sketch::read(&text).unwrap();
    assert!(matches!(
        drum.cards.pop(),
        Some(Card::Back {
            to: 0,
            counted: false,
            ..
        })
    ));
    drum.trap = false;
    drum.name = "add-drum".into();
    (text, cards, drum)
}

/// The store after every drum step, from runs stopped after 1, 2, … steps.
fn drum_trace(m: &drum::Medium, d: &Deck, steps: usize) -> Vec<Json> {
    let len = d.cards.len();
    let mut out = vec![];
    let mut prev = 0usize;
    for i in 1..=steps {
        let mut x = d.clone_deck();
        x.stop_results = None;
        x.stop_cards = i;
        let r = drum::run(m, &x).unwrap();
        let failed = matches!(r.ending, DEnding::Failed(_));
        let pos = (i - 1) % len;
        out.push(obj([
            ("step", i.into()),
            ("card", (pos + 1).into()),
            ("cycle", ((i - 1) / len + 1).into()),
            ("text", card(&d.cards[pos], &[]).into()),
            ("results", r.outcome.results.len().into()),
            (
                "result",
                match r.outcome.results.len() > prev {
                    true => Json::from(r.outcome.results.last().unwrap().to_string()),
                    false => Json::Null,
                },
            ),
            ("store", store(&r.outcome.store)),
            (
                "failed",
                match &r.ending {
                    DEnding::Failed(e) => Json::from(e.clone()),
                    _ => Json::Null,
                },
            ),
        ]));
        prev = r.outcome.results.len();
        if failed {
            break;
        }
    }
    out
}

/// The same steps as a first-card deck (the steps, then one return to the
/// first card), run on the card machine of sketch.rs card by card.
fn card_trace(d: &Deck, cards_n: usize) -> Vec<Json> {
    let mut cyc = d.clone_deck();
    cyc.cards.push(Card::Back {
        to: 0,
        label: "recommence".into(),
        counted: false,
    });
    cyc.stop_results = None;
    cyc.trap = false;
    let mut out = vec![];
    let mut prev = 0usize;
    for j in 1..=cards_n {
        cyc.stop_cards = j;
        let (o, _) = sketch::run_partial(config("1837-12"), &cyc, false);
        let pos = (j - 1) % cyc.cards.len();
        out.push(obj([
            ("card", (pos + 1).into()),
            (
                "text",
                match &cyc.cards[pos] {
                    Card::Back { .. } => Json::from("back to the first card (the return)"),
                    c => Json::from(card(c, &[])),
                },
            ),
            (
                "result",
                match o.results.len() > prev {
                    true => Json::from(o.results.last().unwrap().to_string()),
                    false => Json::Null,
                },
            ),
            ("store", store(&o.store)),
        ]));
        prev = o.results.len();
    }
    out
}

fn main() {
    let commit = std::env::args()
        .nth(1)
        .expect("usage: before_punched_card <analytical-engine commit>");
    let plain = |t: &str| sketch::read(t).unwrap();
    let find = |list: &[(&str, &str)], n: &str| list.iter().find(|d| d.0 == n).unwrap().1.to_string();
    let sets_text = |n: &str| find(cardsets::SETS_DECKS, n);

    // the matrix
    let no5 = cardsets::read(&sets_text("no5-1836-07")).unwrap();
    let unrolled = cardsets::unroll(&no5, &cardsets::passes_of_calcs(&no5, 4));
    let div0 = "Deck div0\nTitle \"12 ÷ 3, 12 ÷ 2, 12 ÷ 1, 12 ÷ 0\"\nStore v1 = 12, v2 = 3\nStop 9 results\nCards\n÷ v1 v2 > v3\nresult v3\n− v2 1 > v2\n";
    let (_, _, add_drum) = counter_decks(&[2, 3]);
    let mut entries: Vec<(String, String, String, D)> = vec![];
    for n in ["drum-differences-1835", "drum-iterate-1836", "drum-multiply-table-1836"] {
        let t = find(DRUM_DECKS, n);
        entries.push((
            n.into(),
            format!("control/drum/{}.txt", n.trim_start_matches("drum-")),
            t.clone(),
            D::Plain(plain(&t)),
        ));
    }
    let rec = find(cardsets::PLAIN_DECKS, "no5-recurrence-1835");
    entries.push((
        "no5-recurrence-1835".into(),
        "control/cardsets/no5-recurrence-1835.txt".into(),
        rec.clone(),
        D::Plain(plain(&rec)),
    ));
    entries.push((
        "no5-1836-07-unrolled".into(),
        "cardsets::unroll of control/cardsets/no5-1836-07.txt, 4 calculations".into(),
        String::new(),
        D::Plain(unrolled),
    ));
    for n in ["no5-1836-07", "no5-lever", "window-lever"] {
        let t = sets_text(n);
        entries.push((
            n.into(),
            format!("control/cardsets/{n}.txt"),
            t.clone(),
            D::Sets(cardsets::read(&t).unwrap()),
        ));
    }
    let sum = find(DECKS, "sum-1837");
    entries.push((
        "sum-1837".into(),
        "control/sum-1837.txt".into(),
        sum.clone(),
        D::Plain(plain(&sum)),
    ));
    entries.push((
        "div0".into(),
        "tests/drum.rs, endings".into(),
        div0.into(),
        D::Plain(plain(div0)),
    ));
    entries.push((
        "add-drum".into(),
        "src/minsky.rs Trap1837, add 2,3, without its return card".into(),
        String::new(),
        D::Plain(add_drum.clone_deck()),
    ));
    let matrix: Vec<Json> = entries
        .iter()
        .map(|(name, origin, text, d)| {
            let (title, cards) = match d {
                D::Plain(p) => (p.title.clone(), p.cards.len()),
                D::Sets(s) => (s.base.title.clone(), cardsets::deck_cards(s)),
            };
            let runs: Vec<Json> = KEYS
                .iter()
                .map(|k| {
                    let mut r = run_one(k, d);
                    if let Json::Obj(f) = &mut r {
                        f.insert(0, ("config".into(), Json::from(*k)));
                    }
                    r
                })
                .collect();
            obj([
                ("name", name.clone().into()),
                ("title", title.into()),
                ("origin", origin.clone().into()),
                ("text", text.clone().into()),
                (
                    "kind",
                    match d {
                        D::Plain(_) => "plain",
                        D::Sets(_) => "sets",
                    }
                    .into(),
                ),
                ("cards", cards.into()),
                ("runs", runs.into()),
            ])
        })
        .collect();

    // the same program, two media
    let media: Vec<Json> = ["drum-differences-1835", "drum-iterate-1836"]
        .iter()
        .map(|n| {
            let t = find(DRUM_DECKS, n);
            let d = plain(&t);
            let full = drum::run(medium("drums-1836-03"), &d).unwrap();
            let len = d.cards.len();
            let drum_steps = drum_trace(medium("drums-1836-03"), &d, full.steps);
            let cards_n = full.steps + full.steps / len;
            obj([
                ("name", (*n).into()),
                ("title", d.title.clone().into()),
                ("text", t.into()),
                ("length", len.into()),
                ("drum", drum_steps.into()),
                ("cards", card_trace(&d, cards_n).into()),
                ("cardsMedium", {
                    let c = drum::run(medium("cards-1836"), &d).unwrap();
                    obj([
                        ("results", values(&c.outcome.results)),
                        ("steps", c.steps.into()),
                        ("cycles", c.cycles.into()),
                    ])
                }),
            ])
        })
        .collect();

    // an instruction that changes its address
    let lv_text = sets_text("no5-lever");
    let lv = cardsets::read(&lv_text).unwrap();
    let lr = cardsets::run("1836-07-L", &lv).unwrap();
    let lever = obj([
        ("text", lv_text.clone().into()),
        (
            "first",
            lv.base
                .cards
                .iter()
                .map(|c| Json::from(card(c, &lv.holes)))
                .collect::<Vec<_>>()
                .into(),
        ),
        ("results", values(&lr.outcome.results)),
        (
            "ending",
            match &lr.ending {
                cardsets::Ending::Stopped(s) => ending("stopped", s.clone()),
                cardsets::Ending::Ended => ending("ended", String::new()),
                cardsets::Ending::Failed(s) => ending("failed", s.clone()),
            },
        ),
        (
            "trace",
            lr.trace
                .iter()
                .filter(|t| t.calc <= 4)
                .map(|t| {
                    obj([
                        ("calc", t.calc.into()),
                        ("pass", t.pass.into()),
                        ("card", t.card.into()),
                        (
                            "acted",
                            match &t.acted {
                                Some(c) => Json::from(card(c, &[])),
                                None => Json::Null,
                            },
                        ),
                        (
                            "writes",
                            Json::Obj(
                                t.writes
                                    .iter()
                                    .map(|(c, v)| (format!("v{c}"), Json::from(v.to_string())))
                                    .collect(),
                            ),
                        ),
                    ])
                })
                .collect::<Vec<_>>()
                .into(),
        ),
    ]);

    // general computation without explicit branching
    let counter: Vec<Json> = [[2i64, 3], [0, 2], [3, 0], [1, 4]]
        .iter()
        .map(|regs| {
            let (text, cards, drum) = counter_decks(regs);
            assert!(drum
                .cards
                .iter()
                .all(|c| matches!(c, Card::Op { .. } | Card::Repeat { .. })));
            let off = drum::run(medium("drums-1836-03"), &drum).unwrap();
            let failure = match &off.ending {
                DEnding::Failed(e) => e.clone(),
                e => panic!("expected a failure, got {e:?}"),
            };
            let on = sketch::run_model(config("1837-12"), &cards, true).unwrap();
            assert!(on.trapped.is_some());
            // Model D changes only how the same state is read (dtrap_to_cards)
            for (c, v) in &on.store {
                assert!(off.outcome.store.get(c).is_some_and(|w| w.same(v)) || v.is_zero());
            }
            let trace = drum_trace(medium("drums-1836-03"), &drum, off.steps + 1);
            let earlier: Vec<Json> = ["drum-1835", "drums-1836-02"]
                .iter()
                .map(|k| {
                    obj([
                        ("config", (*k).into()),
                        ("refusal", drum::accepts(medium(k), &drum).unwrap_err().into()),
                    ])
                })
                .collect();
            let l = Layout { k: 2, n: ADD.len() };
            obj([
                (
                    "input",
                    regs.iter().map(|r| Json::from(*r as usize)).collect::<Vec<_>>().into(),
                ),
                (
                    "machine",
                    simulate(&ADD, regs, 1000)
                        .unwrap()
                        .iter()
                        .map(|r| Json::from(*r as usize))
                        .collect::<Vec<_>>()
                        .into(),
                ),
                ("deck", text.into()),
                (
                    "steps",
                    drum.cards
                        .iter()
                        .map(|c| Json::from(card(c, &[])))
                        .collect::<Vec<_>>()
                        .into(),
                ),
                (
                    "layout",
                    obj([
                        (
                            "counters",
                            (0..2)
                                .map(|r| Json::from(format!("v{}", l.c(r))))
                                .collect::<Vec<_>>()
                                .into(),
                        ),
                        (
                            "flags",
                            (0..2)
                                .map(|r| Json::from(format!("v{}", l.f(r))))
                                .collect::<Vec<_>>()
                                .into(),
                        ),
                        (
                            "states",
                            (0..ADD.len())
                                .map(|j| Json::from(format!("v{}", l.s(j))))
                                .collect::<Vec<_>>()
                                .into(),
                        ),
                        (
                            "next",
                            (0..ADD.len())
                                .map(|j| Json::from(format!("v{}", l.next(j))))
                                .collect::<Vec<_>>()
                                .into(),
                        ),
                        ("w", format!("v{}", Layout::W).into()),
                        ("t", format!("v{}", Layout::T).into()),
                    ]),
                ),
                (
                    "off",
                    obj([
                        ("ending", ending("failed", failure)),
                        ("steps", off.steps.into()),
                        ("cycles", off.cycles.into()),
                        ("store", store(&off.outcome.store)),
                    ]),
                ),
                (
                    "on",
                    obj([
                        ("ending", ending("trap", on.trapped.clone().unwrap())),
                        ("cards", on.cards.into()),
                        ("backings", on.backings.into()),
                        ("steps", (on.cards - on.backings).into()),
                        ("store", store(&on.store)),
                    ]),
                ),
                ("earlier", earlier.into()),
                ("trace", trace.into()),
            ])
        })
        .collect();

    let configs: Vec<Json> = KEYS
        .iter()
        .map(|k| {
            let (date, what) = match MEDIA.iter().find(|m| m.key == *k) {
                Some(m) => (m.date.to_string(), m.what.to_string()),
                None => match cardsets::CONFIGS.iter().find(|c| c.key == *k) {
                    Some(c) => (c.date.to_string(), c.what.to_string()),
                    None => (config(k).date.to_string(), config(k).source.to_string()),
                },
            };
            obj([("key", (*k).into()), ("date", date.into()), ("what", what.into())])
        })
        .collect();

    let mut out = String::new();
    obj([
        ("generator", "examples/before_punched_card.rs".into()),
        ("repository", "https://github.com/chrishayuk/analytical-engine".into()),
        ("commit", commit.into()),
        ("configs", configs.into()),
        ("matrix", matrix.into()),
        ("media", media.into()),
        ("lever", lever),
        ("counter", counter.into()),
    ])
    .write(&mut out);
    println!("{out}");
}
