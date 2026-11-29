//! The card sets of 30–31 July 1836: one set of cards passed once, twice,
//! three times, … with the variables it addresses changing from pass to pass
//! (`sources/notes/card-sets-july-1836.md`, Vol II pp 178–179 and BAB/F/064x
//! No 5; `docs/card-sets-1836.md`). The readings are an AI agent's, unchecked
//! by a person; each rule below is marked **S** (stated on the pages), **I**
//! (implied by the pages or by No 5) or **MC** (a modelling choice, made by no
//! page).
//!
//! Two configurations, kept apart as the note keeps them:
//!
//! - **`1836-07`**, candidate S of the note, its recommended reading (S with
//!   S-c1, S-d, S-e, S-f(i)): a first set F and two auxiliary sets that stand
//!   "one before the other" (p 178, S).
//! - **`1836-07-L`**, candidate L (L1, L-d(ii), L-e): a lever on the plate that
//!   "at each backing advances laterally one hole" (p 178, S) and shifts the
//!   holes of the great-letter variables.
//!
//! Candidate B (a revolving barrel of studs) is not built: no page gives its
//! rate or its wires, and its finite circumference would make its overlay
//! periodic (B-c, I), which the triangular schedule of No 5 is not.
//!
//! ## What both share (the note's §3.0)
//!
//! - F is a list of m cards read one after another from its first (C1, S).
//!   Here each card is a card of the machine of `sketch.rs` (an operation with
//!   its variables, the repeated operation of 7 Mar 1836, or a result), with
//!   some variables written as **holes** (`@g`, `@s`, …) that the arrangement
//!   fills at each pass (C5, I; the notation is MC).
//! - Execution is in calculations; in calculation k, F passes k times; after
//!   each pass F backs to its first card (C2: the counts S, "to its first
//!   card" I), and after the last pass of a calculation the next calculation
//!   begins at F's first card (C3, I). So F itself always passes and backs;
//!   what distinguishes the passes is the arrangement.
//! - Nothing in the store or the mill reaches the arrangement (C4: NF of the
//!   contrary, taken as a rule). k and j are machine state, outside the store.
//! - **An order whose hole the arrangement does not fill at a pass does not
//!   act** at that pass; its card time passes as a blank (MC: the note says
//!   S2 "then pass[es] to a blank", S, but not how a blank combines with F's
//!   card; that the holes of two cards combine as a union is S-b, MC).
//! - The run ends when the arrangement is exhausted (1836-07: no card of the
//!   set due in position), or it is stopped from outside after so many results
//!   or card times (C6, MC; how a run ended is NF).
//!
//! ## 1836-07: sets one before the other (candidate S)
//!
//! - A 2nd set and a 3rd set, each a tape that never recedes (S-c1, MC; S-d
//!   "It does not recede", S, for the 3rd).
//! - The 2nd set stands before F at the first pass of each calculation ("The
//!   1st time No 3 passes a card of the 2nd set is to act", S), and then moves
//!   on one card, out of position until the next calculation (S-c "then pass
//!   to a blank", S; that its next card is the next calculation's, MC). It has
//!   one card per calculation.
//! - The 3rd set stands before F at the 2nd, 3rd, … passes ("acts at the 2nd
//!   3rd &c. passages", S) and moves on one card at each passage where it acts
//!   (S-d). It has one card per pass after the first (S-e, I).
//! - A card of either set may carry the **end-of-calculation mark** (S-f(i),
//!   MC: "a card that says do not back" within the calculation). After a pass
//!   whose auxiliary card has the mark, the next pass is the first of a new
//!   calculation, so the 2nd set comes into position; otherwise the 3rd. F's
//!   own motion is the same either way (C3).
//! - The holes that the small letters and card 1's G_k need are filled by the
//!   same auxiliary cards (S-g, MC: the page names only cards 3 and 6), and so
//!   is the result card's hole (MC: No 5 writes no printing order).
//!
//! So a 1836-07 deck holds its whole schedule in its tapes, and a run has a
//! fixed length set by them: it is a straight-line run written compactly
//! (`unroll`, proved in `formal/Babbage/CardSets.lean`).
//!
//! ## 1836-07-L: the lever (candidate L)
//!
//! - A hole is given a base column and the lever's position: it addresses
//!   base + stride·(position − 1) (L-a, S for the lever's advance; the address
//!   rule and the stride are MC; stride 1 is "one hole").
//! - The lever's position is j, the pass (L1, MC), reset to 1 at each new
//!   calculation (L-c, MC: how it returns is NF). A hole may instead follow k,
//!   the calculation (L-e, MC: card 1's G_k and nothing on the page moves it),
//!   or be fixed.
//! - Backing stops after k passes: a stop at hole k, advanced one hole per
//!   calculation (L-d(ii), MC).
//! - A hole may act only at the first pass, only at later passes, or only at
//!   the last pass of a calculation (MC: the shaded block at the first hole of
//!   No 5's drawing of the plate is not explained; the last-pass guard is the
//!   stop).
//! - The run is endless (K open), stopped from outside; the store is unbounded
//!   (`semantics.md` rule 12), so the windows of great and small letters are
//!   too.
//!
//! The run reuses the card machine of `sketch.rs`: each acting card time is a
//! one-card deck run by `run_partial` on the store as it stands, so cards
//! mean here what they mean there.

use crate::algebra::Value;
use crate::drum;
use crate::sketch::{self, run_partial, Card, Deck, Outcome, Src};
use std::collections::BTreeMap;

/// The placeholder column of hole `i` while the first set is read by
/// `sketch::read`. Columns from `HOLE` up are reserved: `read` refuses a first
/// set that names one, so a placeholder can never be a real column. Holes are
/// resolved only in the first set's cards (`instantiate`); a filled address is
/// a real column and is never resolved again, so fills and store columns may
/// be any number.
const HOLE: usize = 1 << 30; // fits a 32-bit usize (the wasm playground)

pub struct Config {
    pub key: &'static str,
    pub date: &'static str,
    pub what: &'static str,
    pub source: &'static str,
    pub kind: Kind,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Kind {
    Sets,
    Lever,
}

pub const CONFIGS: &[Config] = &[
    Config {
        key: "1836-07",
        date: "31 July 1836",
        what: "a first set passed once, twice, thrice, …, with a 2nd and a 3rd set one before the other (candidate S)",
        source: "Vol II p 178 (\"Two sets of cards one before the other with different times of movement would do the same thing\"), p 179 (\"The 1st time No 3 passes a card of the 2nd set is to act\"; \"The 3rd set of cards acts at the 2nd 3rd &c. passages … It does not recede\"); BAB/F/064x No 5",
        kind: Kind::Sets,
    },
    Config {
        key: "1836-07-L",
        date: "31 July 1836 (alternative)",
        what: "the same first set, its great-letter holes shifted by a lever that advances one hole at each backing (candidate L)",
        source: "Vol II p 178 (\"a lever behind it which at each backing advances laterally one hole … alternately received on each variable … appropriated to the great letters\"); BAB/F/064x No 5",
        kind: Kind::Lever,
    },
];

/// A card of the 2nd or 3rd set: the holes it fills, and the
/// end-of-calculation mark.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct AuxCard {
    pub fills: BTreeMap<usize, usize>,
    pub end: bool,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Index {
    /// The pass j of the calculation (the lever's position).
    Pass,
    /// The calculation k.
    Calc,
    Fixed,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Guard {
    Always,
    /// Only at the first pass of a calculation.
    First,
    /// Only at the 2nd, 3rd, … passes.
    Later,
    /// Only at the last pass of a calculation.
    Last,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct LeverHole {
    pub base: usize,
    pub stride: usize,
    pub index: Index,
    pub guard: Guard,
}

#[derive(Clone, Debug)]
pub enum Arrangement {
    Sets {
        second: Vec<AuxCard>,
        third: Vec<AuxCard>,
    },
    /// One entry per hole.
    Lever(Vec<LeverHole>),
}

/// A deck of card sets: the header and the first set as a `sketch::Deck`
/// (holes as placeholder columns), the names of the holes, and the
/// arrangement that fills them.
pub struct SetsDeck {
    pub base: Deck,
    pub holes: Vec<String>,
    pub arrangement: Arrangement,
}

impl SetsDeck {
    pub fn kind(&self) -> Kind {
        match self.arrangement {
            Arrangement::Sets { .. } => Kind::Sets,
            Arrangement::Lever(_) => Kind::Lever,
        }
    }
}

fn hole_of(c: usize) -> Option<usize> {
    c.checked_sub(HOLE)
}

/// Read a deck of card sets. The header is that of `sketch.rs`; then `First
/// set` and its cards, holes written `@name`; then either `Second set` and
/// `Third set`, one auxiliary card a line (`name=vN …`, `end` for the mark,
/// `blank` for a card that fills nothing), or `Lever`, one hole a line
/// (`@name = vB [+ S] j|k|fixed [first|later|last]`).
pub fn read(text: &str) -> Result<SetsDeck, String> {
    let mut header = String::new();
    let mut first = String::new();
    let mut second = vec![];
    let mut third = vec![];
    let mut lever_lines = vec![];
    let mut section = 0; // 0 header, 1 first, 2 second, 3 third, 4 lever
    let mut holes: Vec<String> = vec![];
    for (i, raw) in text.lines().enumerate() {
        let line = match raw.find('%') {
            Some(p) => &raw[..p],
            None => raw,
        }
        .trim();
        let ln = i + 1;
        match line {
            "First set" => {
                section = 1;
                continue;
            }
            "Second set" => {
                section = 2;
                continue;
            }
            "Third set" => {
                section = 3;
                continue;
            }
            "Lever" => {
                section = 4;
                continue;
            }
            "Cards" => return Err(format!("line {ln}: a deck of card sets has `First set`, not `Cards`")),
            _ => {}
        }
        match section {
            0 => {
                header.push_str(line);
                header.push('\n');
            }
            1 => {
                let mut out = vec![];
                for w in line.split_whitespace() {
                    if let Some(h) = w.strip_prefix('@') {
                        let n = match holes.iter().position(|x| x == h) {
                            Some(n) => n,
                            None => {
                                holes.push(h.to_string());
                                holes.len() - 1
                            }
                        };
                        out.push(format!("v{}", HOLE + n));
                    } else {
                        if let Some(c) = w.strip_prefix('v').and_then(|c| c.parse::<usize>().ok()) {
                            if c >= HOLE {
                                return Err(format!(
                                    "line {ln}: column v{c} is in the range reserved for holes (from v{HOLE})"
                                ));
                            }
                        }
                        out.push(w.to_string());
                    }
                }
                first.push_str(&out.join(" "));
                first.push('\n');
            }
            2 | 3 if !line.is_empty() => {
                let mut c = AuxCard {
                    fills: BTreeMap::new(),
                    end: false,
                };
                for w in line.split_whitespace() {
                    match w {
                        "end" => c.end = true,
                        "blank" => {}
                        _ => {
                            let (h, v) = w
                                .split_once('=')
                                .ok_or_else(|| format!("line {ln}: `hole=vN`, `end` or `blank`: `{w}`"))?;
                            let n = holes
                                .iter()
                                .position(|x| x == h)
                                .ok_or_else(|| format!("line {ln}: no hole `@{h}` in the first set"))?;
                            let v = v
                                .strip_prefix('v')
                                .and_then(|v| v.parse().ok())
                                .ok_or_else(|| format!("line {ln}: a column: `{v}`"))?;
                            c.fills.insert(n, v);
                        }
                    }
                }
                if section == 2 {
                    second.push(c)
                } else {
                    third.push(c)
                }
            }
            4 if !line.is_empty() => lever_lines.push((ln, line.to_string())),
            _ => {}
        }
    }
    if first.trim().is_empty() {
        return Err("no first set".into());
    }
    let base = sketch::read(&format!("{header}Cards\n{first}"))?;
    let arrangement = if lever_lines.is_empty() {
        Arrangement::Sets { second, third }
    } else {
        if !second.is_empty() || !third.is_empty() {
            return Err("a deck has either auxiliary sets or a lever, not both".into());
        }
        let mut lever = vec![None; holes.len()];
        for (ln, l) in lever_lines {
            let err = |m: &str| format!("line {ln}: {m}: `{l}`");
            let (h, r) = l
                .split_once('=')
                .ok_or_else(|| err("`@hole = vB [+ S] j|k|fixed [guard]`"))?;
            let h = h.trim().strip_prefix('@').ok_or_else(|| err("a hole"))?;
            let n = holes
                .iter()
                .position(|x| x == h)
                .ok_or_else(|| err("no such hole in the first set"))?;
            let f: Vec<&str> = r.split_whitespace().collect();
            let base = f
                .first()
                .and_then(|v| v.strip_prefix('v'))
                .and_then(|v| v.parse().ok())
                .ok_or_else(|| err("a base column"))?;
            let mut rest = &f[1..];
            let mut stride = 1;
            if let ["+", s, more @ ..] = rest {
                stride = s.parse().map_err(|_| err("a stride"))?;
                rest = more;
            }
            let (index, rest) = match rest {
                ["j", more @ ..] => (Index::Pass, more),
                ["k", more @ ..] => (Index::Calc, more),
                ["fixed", more @ ..] => (Index::Fixed, more),
                _ => return Err(err("j, k or fixed")),
            };
            let guard = match rest {
                [] => Guard::Always,
                ["first"] => Guard::First,
                ["later"] => Guard::Later,
                ["last"] => Guard::Last,
                _ => return Err(err("first, later or last")),
            };
            lever[n] = Some(LeverHole {
                base,
                stride,
                index,
                guard,
            });
        }
        Arrangement::Lever(
            lever
                .into_iter()
                .enumerate()
                .map(|(i, h)| h.ok_or_else(|| format!("the lever gives no column for `@{}`", holes[i])))
                .collect::<Result<_, _>>()?,
        )
    };
    Ok(SetsDeck {
        base,
        holes,
        arrangement,
    })
}

/// One pass of F: which calculation and pass it is (counting from 1), the
/// columns the arrangement puts in the holes, and whether it ends its
/// calculation.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Pass {
    pub calc: usize,
    pub pass: usize,
    pub fills: BTreeMap<usize, usize>,
    pub last: bool,
}

/// The passes of a run, in order, as the arrangement gives them. For
/// `1836-07` the list ends when the set due in position has no card; for the
/// lever it never ends.
pub fn passes(d: &SetsDeck) -> Box<dyn Iterator<Item = Pass> + '_> {
    match &d.arrangement {
        Arrangement::Sets { second, third } => {
            let (mut s2, mut s3, mut first, mut calc, mut pass) = (0, 0, true, 0, 0);
            Box::new(std::iter::from_fn(move || {
                let card = if first {
                    s2 += 1;
                    calc += 1;
                    pass = 1;
                    second.get(s2 - 1)?
                } else {
                    s3 += 1;
                    pass += 1;
                    third.get(s3 - 1)?
                };
                first = card.end;
                Some(Pass {
                    calc,
                    pass,
                    fills: card.fills.clone(),
                    last: card.end,
                })
            }))
        }
        Arrangement::Lever(holes) => {
            let (mut k, mut j) = (1usize, 0usize);
            Box::new(std::iter::from_fn(move || {
                // the lever advances one hole at each backing; after the
                // pass at the stop (hole k) the next calculation begins
                if j < k {
                    j += 1;
                } else {
                    k += 1;
                    j = 1;
                }
                let fills = holes
                    .iter()
                    .enumerate()
                    .filter(|(_, h)| match h.guard {
                        Guard::Always => true,
                        Guard::First => j == 1,
                        Guard::Later => j > 1,
                        Guard::Last => j == k,
                    })
                    .map(|(n, h)| {
                        let p = match h.index {
                            Index::Pass => j,
                            Index::Calc => k,
                            Index::Fixed => 1,
                        };
                        (n, h.base + h.stride * (p - 1))
                    })
                    .collect();
                Some(Pass {
                    calc: k,
                    pass: j,
                    fills,
                    last: j == k,
                })
            }))
        }
    }
}

fn fill_src(s: &Src, fills: &BTreeMap<usize, usize>) -> Option<Src> {
    match s {
        Src::Col(c) => match hole_of(*c) {
            Some(h) => fills.get(&h).map(|&v| Src::Col(v)),
            None => Some(s.clone()),
        },
        _ => Some(s.clone()),
    }
}

fn fill_col(c: usize, fills: &BTreeMap<usize, usize>) -> Option<usize> {
    match hole_of(c) {
        Some(h) => fills.get(&h).copied(),
        None => Some(c),
    }
}

/// F's card as it acts at a pass, or `None` if a hole of it is not filled
/// (it does not act: a blank).
pub fn instantiate(card: &Card, fills: &BTreeMap<usize, usize>) -> Option<Card> {
    Some(match card {
        Card::Op { op, a, b, to } => Card::Op {
            op: *op,
            a: fill_src(a, fills)?,
            b: fill_src(b, fills)?,
            to: to.iter().map(|&c| fill_col(c, fills)).collect::<Option<_>>()?,
        },
        Card::Repeat { op, col, b, n } => Card::Repeat {
            op: *op,
            col: fill_col(*col, fills)?,
            b: fill_src(b, fills)?,
            n: fill_src(n, fills)?,
        },
        Card::Result { col, off } => Card::Result {
            col: fill_col(*col, fills)?,
            off: *off,
        },
        other => other.clone(),
    })
}

/// A plain deck or a deck of card sets, for the comparisons.
#[derive(Clone, Copy)]
pub enum AnyDeck<'a> {
    Plain(&'a Deck),
    Sets(&'a SetsDeck),
}

/// The keys `accepts_by` knows, in date order.
pub const KEYS: &[&str] = &[
    "drum-1835",
    "drums-1836-02",
    "drums-1836-03",
    "cards-1836",
    "1836-07",
    "1836-07-L",
    "1837-12",
    "1838-05",
];

/// Whether the configuration can order every card and arrangement the deck
/// uses. 1836-07 and its alternative have every card of the first cards of
/// June–July 1836 (I: the card sets are added to them; nothing is said to be
/// lost), and their own arrangement. A first set may not hold a card of
/// December 1837 or later, a row of letter cards (L/023, 1838), or wheels.
pub fn accepts_by(key: &str, d: AnyDeck) -> Result<(), String> {
    let cfg = CONFIGS.iter().find(|c| c.key == key);
    match (d, cfg) {
        (AnyDeck::Plain(p), Some(_)) => drum::accepts(medium("cards-1836"), p),
        (AnyDeck::Sets(s), Some(c)) => {
            if s.kind() != c.kind {
                return Err(match s.kind() {
                    Kind::Lever => "a lever shifting the holes (the alternative of p 178)".into(),
                    Kind::Sets => "auxiliary sets one before the other (p 179)".into(),
                });
            }
            if s.base.wheels.is_some() || !s.base.rows.is_empty() {
                return Err("combinatorial wheels or letter cards in the first set (1837–1838)".into());
            }
            drum::accepts(medium("cards-1836"), &s.base).map_err(|e| format!("in the first set: {e}"))
        }
        (AnyDeck::Plain(p), None) => match drum::MEDIA.iter().find(|m| m.key == key) {
            Some(m) => drum::accepts(m, p),
            None => sketch::accepts(sketch_config(key), p),
        },
        (AnyDeck::Sets(s), None) => Err(match s.kind() {
            Kind::Sets => {
                "a first set passed different numbers of times, with auxiliary sets (from 31 July 1836)".into()
            }
            Kind::Lever => {
                "a first set passed different numbers of times, its holes shifted with the pass (from 31 July 1836)"
                    .into()
            }
        }),
    }
}

fn medium(key: &str) -> &'static drum::Medium {
    drum::MEDIA.iter().find(|m| m.key == key).unwrap()
}

fn sketch_config(key: &str) -> &'static sketch::Config {
    sketch::CONFIGS
        .iter()
        .find(|c| c.key == key)
        .unwrap_or_else(|| panic!("no configuration `{key}`"))
}

/// How a run of card sets ended.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Ending {
    /// The set due in position had no card: the arrangement is exhausted.
    Ended,
    /// Stopped from outside after so many results or card times.
    Stopped(String),
    /// An operation the mill cannot do.
    Failed(String),
}

/// One card time: where it falls, F's card number (from 1), the card as it
/// acted (`None`: a blank), and the columns it changed.
#[derive(Clone)]
pub struct CardTime {
    pub calc: usize,
    pub pass: usize,
    pub card: usize,
    pub acted: Option<Card>,
    pub writes: Vec<(usize, Value)>,
}

pub struct SetsRun {
    /// Results, store, mill counts; `cards` counts the cards that acted.
    pub outcome: Outcome,
    pub ending: Ending,
    /// Card times passed, blanks included: m for each pass.
    pub card_times: usize,
    pub blanks: usize,
    pub passes: usize,
    /// Calculations completed.
    pub calcs: usize,
    pub trace: Vec<CardTime>,
}

/// Run a deck of card sets under the configuration of its kind. `Err` is a
/// refusal. Every acting card is run as a one-card deck of `sketch.rs` on the
/// store as it stands.
pub fn run(key: &str, d: &SetsDeck) -> Result<SetsRun, String> {
    accepts_by(key, AnyDeck::Sets(d))?;
    let host = sketch_config("1836-03");
    let mut store: BTreeMap<usize, Value> = d.base.store.iter().cloned().collect();
    let mut o = Outcome::default();
    let mut trace = vec![];
    let (mut card_times, mut blanks, mut npasses, mut calcs) = (0, 0, 0, 0);
    let stop = |o: &Outcome, card_times: usize| -> Option<String> {
        if d.base.stop_results.is_some_and(|n| o.results.len() >= n) {
            Some(format!("stopped after {} results", o.results.len()))
        } else if card_times >= d.base.stop_cards {
            Some(format!("stopped after {card_times} card times"))
        } else {
            None
        }
    };
    let ending = 'run: {
        for p in passes(d) {
            npasses += 1;
            for (r, card) in d.base.cards.iter().enumerate() {
                if let Some(s) = stop(&o, card_times) {
                    break 'run Ending::Stopped(s);
                }
                card_times += 1;
                let acted = instantiate(card, &p.fills);
                let mut writes = vec![];
                if let Some(c) = &acted {
                    let one = Deck {
                        name: d.base.name.clone(),
                        title: String::new(),
                        letters: d.base.letters.clone(),
                        store: store.iter().map(|(k, v)| (*k, v.clone())).collect(),
                        rows: vec![],
                        wheels: None,
                        stop_results: None,
                        stop_cards: 1,
                        trap: false,
                        expect: vec![],
                        cards: vec![c.clone()],
                    };
                    let (x, res) = run_partial(host, &one, false);
                    for (k, v) in &x.store {
                        if store.get(k).is_none_or(|w| !w.same(v)) {
                            writes.push((*k, v.clone()));
                        }
                    }
                    for k in store.keys() {
                        if !x.store.contains_key(k) {
                            writes.push((*k, Value::zero()));
                        }
                    }
                    o.cards += 1;
                    for (s, n) in x.mill {
                        *o.mill.entry(s).or_default() += n;
                    }
                    o.results.extend(x.results);
                    store = x.store;
                    if let Err(e) = res {
                        trace.push(CardTime {
                            calc: p.calc,
                            pass: p.pass,
                            card: r + 1,
                            acted,
                            writes,
                        });
                        break 'run Ending::Failed(format!("calculation {}, pass {}, {e}", p.calc, p.pass));
                    }
                } else {
                    blanks += 1;
                }
                trace.push(CardTime {
                    calc: p.calc,
                    pass: p.pass,
                    card: r + 1,
                    acted,
                    writes,
                });
            }
            if p.last {
                calcs += 1;
            }
        }
        Ending::Ended
    };
    o.halted = ending == Ending::Ended;
    o.store = store;
    o.stopped = match &ending {
        Ending::Stopped(s) => Some(s.clone()),
        _ => None,
    };
    Ok(SetsRun {
        outcome: o,
        ending,
        card_times,
        blanks,
        passes: npasses,
        calcs,
        trace,
    })
}

/// The passes of the first `calcs` calculations (fewer if the arrangement
/// ends first).
pub fn passes_of_calcs(d: &SetsDeck, calcs: usize) -> Vec<Pass> {
    passes(d).take_while(|p| p.calc <= calcs).collect()
}

/// The fixed-sequence deck that does what a run of `passes` does: F written
/// out once for each pass, its holes filled, the blanks left out. It has no
/// backing and no arrangement, so the first cards (`cards-1836`), the drums of
/// 1835–1836 and `1836-03` accept it. With the blanks counted it is m cards a
/// pass, m·K(K+1)/2 for K calculations of No 5.
pub fn unroll(d: &SetsDeck, passes: &[Pass]) -> Deck {
    let cards: Vec<Card> = passes
        .iter()
        .flat_map(|p| d.base.cards.iter().filter_map(|c| instantiate(c, &p.fills)))
        .collect();
    Deck {
        name: format!("{}-unrolled", d.base.name),
        title: format!("{}, written out pass by pass", d.base.title),
        letters: d.base.letters.clone(),
        store: d.base.store.clone(),
        rows: vec![],
        wheels: None,
        stop_results: None,
        stop_cards: cards.len(),
        trap: false,
        expect: vec![],
        cards,
    }
}

/// The lever's schedule for `calcs` calculations written into auxiliary
/// sets: for each pass, the columns the lever gives, on the 2nd set's card
/// at a first pass and on the 3rd set's otherwise, the last pass of each
/// calculation marked. The two candidates "differ only in how the schedule
/// is stored" (note §3.5); this is that translation, for a finite run.
pub fn lever_to_sets(d: &SetsDeck, calcs: usize) -> SetsDeck {
    let (mut second, mut third) = (vec![], vec![]);
    for p in passes_of_calcs(d, calcs) {
        let c = AuxCard {
            fills: p.fills,
            end: p.last,
        };
        if p.pass == 1 {
            second.push(c)
        } else {
            third.push(c)
        }
    }
    SetsDeck {
        base: Deck {
            name: format!("{}-sets", d.base.name),
            title: d.base.title.clone(),
            letters: d.base.letters.clone(),
            store: d.base.store.clone(),
            rows: vec![],
            wheels: None,
            stop_results: d.base.stop_results,
            stop_cards: d.base.stop_cards,
            trap: false,
            expect: d.base.expect.clone(),
            cards: d.base.cards.clone(),
        },
        holes: d.holes.clone(),
        arrangement: Arrangement::Sets { second, third },
    }
}

/// The number of cards a deck of card sets is made of: F and the auxiliary
/// cards (for the lever, F alone: its schedule is in the mechanism).
pub fn deck_cards(d: &SetsDeck) -> usize {
    d.base.cards.len()
        + match &d.arrangement {
            Arrangement::Sets { second, third } => second.len() + third.len(),
            Arrangement::Lever(_) => 0,
        }
}

pub const SETS_DECKS: &[(&str, &str)] = &[
    ("no5-1836-07", include_str!("../control/cardsets/no5-1836-07.txt")),
    ("no5-lever", include_str!("../control/cardsets/no5-lever.txt")),
    ("window-lever", include_str!("../control/cardsets/window-lever.txt")),
];

pub const PLAIN_DECKS: &[(&str, &str)] = &[(
    "no5-recurrence-1835",
    include_str!("../control/cardsets/no5-recurrence-1835.txt"),
)];
