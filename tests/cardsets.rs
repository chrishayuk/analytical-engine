//! The card sets of 31 July 1836 (src/cardsets.rs, docs/card-sets-1836.md):
//! No 5 reproduced by sets and by the lever, against the notation's rows; which
//! decks each configuration accepts; the unrolling into a fixed-sequence deck;
//! and the tested halves of the separation arguments.

use babbage::algebra::Value;
use babbage::cardsets::{
    accepts_by, deck_cards, lever_to_sets, passes_of_calcs, read, run, unroll, AnyDeck, Arrangement, Ending, SetsDeck,
    KEYS, PLAIN_DECKS, SETS_DECKS,
};
use babbage::drum::{self, fits_store_drums, store_drum_load, DRUM_DECKS, MEDIA};
use babbage::rat::Rat;
use babbage::sketch::{self, expected, Deck, DECKS};

fn sets(name: &str) -> SetsDeck {
    read(SETS_DECKS.iter().find(|d| d.0 == name).unwrap().1).unwrap()
}

fn plain(name: &str) -> Deck {
    sketch::read(PLAIN_DECKS.iter().find(|d| d.0 == name).unwrap().1).unwrap()
}

fn medium(key: &str) -> &'static drum::Medium {
    MEDIA.iter().find(|m| m.key == key).unwrap()
}

fn l(s: &str) -> Value {
    Value::letter(s)
}

fn n(x: i128) -> Value {
    Value::constant(Rat::int(x))
}

fn same(xs: &[Value], ys: &[Value]) -> bool {
    xs.len() == ys.len() && xs.iter().zip(ys).all(|(x, y)| x.same(y))
}

/// The store with these columns set (others as they were).
fn with_store(d: &mut Deck, cols: &[(usize, Value)]) {
    for (c, v) in cols {
        d.store.retain(|(k, _)| k != c);
        d.store.push((*c, v.clone()));
    }
}

/// The coefficients as F/067x writes them: B = Aa, C = Ba + Ab, D = Ca + Bb +
/// Ac, E = Da + Cb + Bc + Ad, …: the k-th is the sum over the earlier great
/// letters, newest first, times a, b, c, …
fn series(a0: &Value, small: &[Value], k: usize) -> Vec<Value> {
    let mut great = vec![a0.clone()]; // A, B, C, …
    for i in 0..k {
        let mut x = Value::zero();
        for (j, s) in small.iter().enumerate().take(i + 1) {
            x = x.add(&great[i - j].mul(s));
        }
        great.push(x);
    }
    great.split_off(1)
}

/// No 5 by the 1836-07 deck: four calculations of 1, 2, 3, 4 passes of nine
/// cards, the table F/067x gives, and the run ending with its sets.
#[test]
fn no5_by_sets() {
    let d = sets("no5-1836-07");
    let r = run("1836-07", &d).unwrap();
    assert_eq!(expected(&d.base, &r.outcome), Vec::<String>::new());
    assert_eq!(r.ending, Ending::Ended);
    assert_eq!((r.calcs, r.passes, r.card_times), (4, 10, 9 * 4 * 5 / 2));
    let small = [l("a"), l("b"), l("c"), l("d")];
    assert!(same(&r.outcome.results, &series(&l("A"), &small, 4)));
    // written as on the sheet: C = Ba + Ab, D = Ca + Bb + Ac, E = Da + Cb + Bc + Ad
    let res = &r.outcome.results;
    let (b, c, dd, e) = (&res[0], &res[1], &res[2], &res[3]);
    assert!(b.same(&l("A").mul(&l("a"))));
    assert!(c.same(&b.mul(&l("a")).add(&l("A").mul(&l("b")))));
    assert!(dd.same(&c.mul(&l("a")).add(&b.mul(&l("b"))).add(&l("A").mul(&l("c")))));
    assert!(e.same(
        &dd.mul(&l("a"))
            .add(&c.mul(&l("b")))
            .add(&b.mul(&l("c")))
            .add(&l("A").mul(&l("d")))
    ));
}

/// The run card by card against No 5's rows as the note transcribes them
/// (row 9(j − 1) + r of group k is card r of pass j of calculation k).
#[test]
fn no5_rows() {
    let d = sets("no5-1836-07");
    let r = run("1836-07", &d).unwrap();
    let at = |k: usize, j: usize, c: usize| r.trace.iter().find(|t| (t.calc, t.pass, t.card) == (k, j, c)).unwrap();
    let wrote = |k, j, c, col: usize| -> Option<Value> {
        at(k, j, c)
            .writes
            .iter()
            .find(|(x, _)| *x == col)
            .map(|(_, v)| v.clone())
    };
    let res = &r.outcome.results;
    let (bb, cc, dd) = (&res[0], &res[1], &res[2]);
    let (g1, g2, g3) = (10, 12, 14);
    for k in 1..=4 {
        // row 1: "A" entered in G_k at the start of each group, and only there
        let gk = 10 + 2 * (k - 1);
        assert!(wrote(k, 1, 1, gk).unwrap().same(&l("A")), "calc {k}");
        for j in 2..=k {
            assert!(at(k, j, 1).acted.is_none(), "card 1 is blank at pass {j}");
        }
        // row 3: "the zero marked at 3 … for each of the Calc.ns": G1 to 0, pass 1
        assert!(wrote(k, 1, 3, g1).unwrap().is_zero(), "calc {k}");
        // card 6 acts only at passes j ≥ 2
        assert!(at(k, 1, 6).acted.is_none());
    }
    // "the 0/B in 12 & 15": group 2, G2 at 0 at row 12, B at row 15
    assert!(wrote(2, 2, 3, g2).unwrap().is_zero());
    assert!(wrote(2, 2, 6, g2).unwrap().same(bb));
    // group 3: G2 0 at 12 and C at 15; G3 0 at 21 and B at 24
    assert!(wrote(3, 2, 3, g2).unwrap().is_zero());
    assert!(wrote(3, 2, 6, g2).unwrap().same(cc));
    assert!(wrote(3, 3, 3, g3).unwrap().is_zero());
    assert!(wrote(3, 3, 6, g3).unwrap().same(bb));
    // G1 (row 5 of each pass): Ca, then Ca + Bb, then D (group 3)
    let (a, b, c) = (l("a"), l("b"), l("c"));
    assert!(wrote(3, 1, 5, g1).unwrap().same(&cc.mul(&a)));
    assert!(wrote(3, 2, 5, g1).unwrap().same(&cc.mul(&a).add(&bb.mul(&b))));
    assert!(wrote(3, 3, 5, g1).unwrap().same(dd));
    // group 4, cut off by the foot of the sheet: Da, Da + Cb, Da + Cb + Bc
    assert!(wrote(4, 1, 5, g1).unwrap().same(&dd.mul(&a)));
    assert!(wrote(4, 2, 5, g1).unwrap().same(&dd.mul(&a).add(&cc.mul(&b))));
    assert!(wrote(4, 3, 5, g1)
        .unwrap()
        .same(&dd.mul(&a).add(&cc.mul(&b)).add(&bb.mul(&c))));
    // the great letters move one column right in each group: at the start of
    // group 4, G1..G4 = D, C, B, A
    let before4 = r
        .trace
        .iter()
        .position(|t| (t.calc, t.pass, t.card) == (4, 1, 2))
        .unwrap();
    let mut g = std::collections::BTreeMap::new();
    for (col, v) in d.base.store.iter() {
        g.insert(*col, v.clone());
    }
    for t in &r.trace[..before4] {
        for (col, v) in &t.writes {
            g.insert(*col, v.clone());
        }
    }
    for (col, want) in [(10, dd), (12, cc), (14, bb), (16, &l("A"))] {
        assert!(g[&col].same(want), "v{col}");
    }
}

/// With numbers: p 176's check, "such constants that the coeff. of the series
/// may all be some very simple numbers as unity or all be in geom. progress";
/// and other numbers against the recurrence.
#[test]
fn no5_with_numbers() {
    for (store, want) in [
        ([1, 1, 0, 0, 0], vec![1, 1, 1, 1]),
        ([1, 1, 1, 1, 1], vec![1, 2, 4, 8]),
        ([1, 2, 0, 0, 0], vec![2, 4, 8, 16]),
    ] {
        let mut d = sets("no5-1836-07");
        d.base.expect.clear();
        with_store(
            &mut d.base,
            &[
                (1, n(store[0])),
                (11, n(store[1])),
                (13, n(store[2])),
                (15, n(store[3])),
                (17, n(store[4])),
            ],
        );
        let r = run("1836-07", &d).unwrap();
        assert!(same(
            &r.outcome.results,
            &want.iter().map(|&x| n(x)).collect::<Vec<_>>()
        ));
    }
    let mut d = sets("no5-1836-07");
    d.base.expect.clear();
    let (a0, small) = (n(3), [n(2), n(-5), n(7), n(11)]);
    with_store(
        &mut d.base,
        &[(1, a0.clone()), (11, small[0].clone()), (13, small[1].clone())],
    );
    with_store(&mut d.base, &[(15, small[2].clone()), (17, small[3].clone())]);
    let r = run("1836-07", &d).unwrap();
    assert!(same(&r.outcome.results, &series(&a0, &small, 4)));
}

/// The lever gives the same four coefficients, card for card, and runs on;
/// its schedule written into sets is the 1836-07 deck's.
#[test]
fn lever_and_sets_agree() {
    let s = sets("no5-1836-07");
    let lv = sets("no5-lever");
    let rs = run("1836-07", &s).unwrap();
    let rl = run("1836-07-L", &lv).unwrap();
    assert_eq!(expected(&lv.base, &rl.outcome), Vec::<String>::new());
    assert!(matches!(rl.ending, Ending::Stopped(ref e) if e.contains("6 results")));
    assert!(same(&rl.outcome.results[..4], &rs.outcome.results));
    let small: Vec<Value> = ["a", "b", "c", "d", "e", "f"].iter().map(|x| l(x)).collect();
    assert!(same(&rl.outcome.results, &series(&l("A"), &small, 6)));
    // the trace of the first four calculations is the same, card for card
    for (x, y) in rs.trace.iter().zip(&rl.trace) {
        assert_eq!((x.calc, x.pass, x.card), (y.calc, y.pass, y.card));
        assert_eq!(x.acted.is_some(), y.acted.is_some(), "{:?}", (x.calc, x.pass, x.card));
        assert_eq!(x.writes.len(), y.writes.len());
        for ((c, v), (e, w)) in x.writes.iter().zip(&y.writes) {
            assert!(c == e && v.same(w));
        }
    }
    // "they differ only in how the schedule is stored"
    let t = lever_to_sets(&lv, 4);
    match (&t.arrangement, &s.arrangement) {
        (Arrangement::Sets { second: a, third: b }, Arrangement::Sets { second: c, third: e }) => {
            assert_eq!((a, b), (c, e))
        }
        _ => unreachable!(),
    }
}

/// Which decks each configuration accepts, from the great drum of 1835 to May
/// 1838. A deck of card sets is refused by every configuration but its own
/// (a difference of instruction set); 1836-07 and its alternative accept every
/// plain deck the first cards accept, and run it as they do.
#[test]
fn which_configurations_accept_which_decks() {
    let mut plains: Vec<Deck> = DRUM_DECKS
        .iter()
        .chain(DECKS.iter())
        .chain(PLAIN_DECKS.iter())
        .map(|(_, t)| sketch::read(t).unwrap())
        .collect();
    let s = sets("no5-1836-07");
    let lv = sets("no5-lever");
    plains.push(unroll(&s, &passes_of_calcs(&s, 4)));
    plains.push(unroll(&lv, &passes_of_calcs(&lv, 4)));
    for d in &plains {
        let by = |k: &str| accepts_by(k, AnyDeck::Plain(d)).is_ok();
        assert_eq!(by("1836-07"), by("cards-1836"), "{}", d.name);
        assert_eq!(by("1836-07-L"), by("cards-1836"), "{}", d.name);
        // what the first cards accept, December 1837 accepts
        assert!(!by("cards-1836") || by("1837-12"), "{}", d.name);
        if d.name.contains("unrolled") || d.name.contains("recurrence") {
            for k in KEYS {
                assert!(by(k), "{} under {k}", d.name);
            }
        }
    }
    let row = |d: &SetsDeck| -> Vec<&str> {
        KEYS.iter()
            .filter(|k| accepts_by(k, AnyDeck::Sets(d)).is_ok())
            .copied()
            .collect()
    };
    assert_eq!(row(&s), ["1836-07"]);
    assert_eq!(row(&lv), ["1836-07-L"]);
    assert_eq!(row(&sets("window-lever")), ["1836-07-L"]);
    assert!(accepts_by("1837-12", AnyDeck::Sets(&s))
        .unwrap_err()
        .contains("31 July 1836"));
    assert!(accepts_by("cards-1836", AnyDeck::Sets(&lv))
        .unwrap_err()
        .contains("shifted"));
    // a first set may not hold a backing card of December 1837
    let bad = read("Deck x\nFirst set\nf:\n+ v1 1 > v1\nback f always\nSecond set\nend\n").unwrap();
    assert!(accepts_by("1836-07", AnyDeck::Sets(&bad))
        .unwrap_err()
        .contains("backing card"));
    // a plain deck under 1836-07 runs as under the first cards
    let m = sketch::read(DRUM_DECKS[1].1).unwrap();
    assert!(accepts_by("1836-07", AnyDeck::Plain(&m)).is_ok());
    let x = drum::run(medium("cards-1836"), &m).unwrap();
    assert!(expected(&m, &x.outcome).is_empty());
}

/// Program size. A run of K calculations is m·K(K+1)/2 card times; written
/// out as a fixed sequence, with the blanks left out, it gives the same
/// results and the same store under the first cards (one cycle), under the
/// drums of March 1836 and as a halting deck of 1836-03.
#[test]
fn unrolling() {
    let lv = sets("no5-lever");
    let mut sizes = vec![];
    for (name, key, ks) in [("no5-1836-07", "1836-07", 1..=4), ("no5-lever", "1836-07-L", 1..=7)] {
        for k in ks {
            let mut dk = sets(name);
            dk.base.stop_results = Some(k);
            dk.base.expect.clear();
            let p = passes_of_calcs(&dk, k);
            assert_eq!(p.len(), k * (k + 1) / 2);
            let r = run(key, &dk).unwrap();
            assert_eq!(r.card_times, 9 * k * (k + 1) / 2);
            let u = unroll(&dk, &p);
            assert_eq!(u.cards.len(), r.card_times - r.blanks);
            for m in ["drums-1836-03", "cards-1836"] {
                let x = drum::run(medium(m), &u).unwrap();
                assert_eq!((x.steps, x.cycles), (u.cards.len(), 1), "{m}");
                assert!(same(&x.outcome.results, &r.outcome.results), "{m}, K = {k}");
                for (c, v) in &r.outcome.store {
                    assert!(x.outcome.store.get(c).cloned().unwrap_or_else(Value::zero).same(v));
                }
            }
            let h = sketch::run(sketch::CONFIGS.iter().find(|c| c.key == "1836-03").unwrap(), &u).unwrap();
            assert!(h.halted && same(&h.results, &r.outcome.results));
            sizes.push((key, k, deck_cards(&dk), r.card_times, u.cards.len()));
        }
    }
    // the deck sizes: 1836-07 grows with its tapes, a card a pass; the lever
    // stays at nine cards; the straight-line deck grows with the card times
    assert_eq!(
        sizes,
        [
            ("1836-07", 1, 19, 9, 8),
            ("1836-07", 2, 19, 27, 23),
            ("1836-07", 3, 19, 54, 45),
            ("1836-07", 4, 19, 90, 74),
            ("1836-07-L", 1, 9, 9, 8),
            ("1836-07-L", 2, 9, 27, 23),
            ("1836-07-L", 3, 9, 54, 45),
            ("1836-07-L", 4, 9, 90, 74),
            ("1836-07-L", 5, 9, 135, 110),
            ("1836-07-L", 6, 9, 189, 153),
            ("1836-07-L", 7, 9, 252, 203),
        ]
    );
    // the 1836-07 deck that does K calculations: 9 + K + K(K-1)/2 cards
    for k in 1..=12 {
        let t = lever_to_sets(&lv, k);
        assert_eq!(deck_cards(&t), 9 + k * (k + 1) / 2);
    }
}

/// Capacity, kept apart: the unrolled deck's studs on the store drums grow
/// with K (G1 receives at every pass), so a drum of a supposed 200 studs a
/// variable holds No 5 to a bounded number of coefficients; cards hold any.
#[test]
fn unrolled_store_drum_load() {
    let lv = sets("no5-lever");
    let load = |k| store_drum_load(&unroll(&lv, &passes_of_calcs(&lv, k)))[&10];
    // per calculation k: 2 a pass at card 5, 3 at cards 2-3 of the first
    // pass, 1 for the result; and card 1 of the first calculation
    for k in 1..=20 {
        assert_eq!(load(k), k * k + 5 * k + 1, "K = {k}");
    }
    let first_over = (1..).find(|&k| load(k) > 200).unwrap();
    assert_eq!(first_over, 12);
    let u = unroll(&lv, &passes_of_calcs(&lv, first_over));
    assert!(fits_store_drums(medium("drums-1836-03"), &u, 200).is_err());
    assert!(fits_store_drums(medium("cards-1836"), &u, 200).is_ok());
}

/// The tested half of the expressiveness argument. Every plain deck reads only
/// the columns it names (under either reading of rule 3a: a repetition count
/// comes from a number card or a named column). The lever's tables read every
/// column of their windows: for each N, a column that a change of alters the
/// N-th coefficient. A fixed-width deck of the drums gives the same table as
/// the lever as long as the small letters beyond its width are zero.
#[test]
fn windows_and_locality() {
    // the window deck: v100; v100, v101; v100, v101, v102; …
    let w = sets("window-lever");
    let r = run("1836-07-L", &w).unwrap();
    assert_eq!(expected(&w.base, &r.outcome), Vec::<String>::new());
    // No 5 by the lever, numbers: s_N = 1 alone, A = 1, makes the (N)th
    // coefficient 1 where it was 0; the fixed-width recurrence deck ignores
    // every small letter beyond d
    let rec = plain("no5-recurrence-1835");
    for big_n in 1..=8usize {
        let col = 11 + 2 * (big_n - 1);
        let mut lv = sets("no5-lever");
        lv.base.expect.clear();
        lv.base.stop_results = Some(8);
        lv.base.store = vec![(1, n(1))];
        let base = run("1836-07-L", &lv).unwrap().outcome.results;
        with_store(&mut lv.base, &[(col, n(1))]);
        let moved = run("1836-07-L", &lv).unwrap().outcome.results;
        assert!(base[big_n - 1].is_zero() && moved[big_n - 1].same(&n(1)), "s_{big_n}");
        let mut d = rec.clone_deck();
        d.expect.clear();
        d.stop_results = Some(8);
        d.store = vec![(10, n(1))];
        let x = drum::run(medium("drum-1835"), &d).unwrap().outcome.results;
        with_store(&mut d, &[(col, n(1))]);
        let y = drum::run(medium("drum-1835"), &d).unwrap().outcome.results;
        assert_eq!(same(&x, &y), big_n > 4, "s_{big_n}");
    }
    // the same table, with letters a-d and e = f = 0
    let mut lv = sets("no5-lever");
    lv.base.stop_results = Some(8);
    lv.base.store.retain(|(c, _)| *c != 19 && *c != 21);
    let a = run("1836-07-L", &lv).unwrap().outcome.results;
    let mut d = rec.clone_deck();
    d.stop_results = Some(8);
    let b = drum::run(medium("drum-1835"), &d).unwrap().outcome.results;
    assert!(same(&a, &b));
    // locality, over every plain deck: a column no card names changes nothing
    for (name, t) in DRUM_DECKS.iter().chain(DECKS.iter()) {
        let mut d = sketch::read(t).unwrap();
        d.stop_cards = d.stop_cards.min(2000);
        let far = 1_000_000;
        let x = drum::run(medium("cards-1836"), &d);
        let cfg = sketch::CONFIGS.iter().find(|c| sketch::accepts(c, &d).is_ok());
        let y = cfg.map(|c| sketch::run(c, &d));
        d.store.push((far, n(7)));
        if let Ok(x) = x {
            let x2 = drum::run(medium("cards-1836"), &d).unwrap();
            assert!(same(&x.outcome.results, &x2.outcome.results), "{name}");
        }
        if let (Some(c), Some(Ok(y))) = (cfg, y) {
            let y2 = sketch::run(c, &d).unwrap();
            assert!(same(&y.results, &y2.results), "{name}");
        }
    }
}

/// Against December 1837: its counted groups take their count from the
/// wheels, so how many cards a run passes depends on the data. In 1836-07 it
/// never does: the card times of a run are fixed by its sets.
#[test]
fn counts_fixed_against_counts_given() {
    let mut times = vec![];
    for store in [[1, 1, 1, 1, 1], [2, 3, 5, 7, 11], [0, 0, 0, 0, 0]] {
        let mut d = sets("no5-1836-07");
        d.base.expect.clear();
        with_store(
            &mut d.base,
            &[
                (1, n(store[0])),
                (11, n(store[1])),
                (13, n(store[2])),
                (15, n(store[3])),
                (17, n(store[4])),
            ],
        );
        times.push(run("1836-07", &d).unwrap().card_times);
    }
    assert_eq!(times, [90, 90, 90]);
    let fact = DECKS.iter().find(|d| d.0 == "factorial-1837").unwrap().1;
    let c = sketch::CONFIGS.iter().find(|c| c.key == "1837-12").unwrap();
    let cards: Vec<usize> = [3, 5, 10]
        .iter()
        .map(|&w| {
            let mut d = sketch::read(fact).unwrap();
            d.wheels = Some(w);
            d.expect.clear();
            sketch::run(c, &d).unwrap().cards
        })
        .collect();
    assert_eq!(cards, [10, 16, 31]);
}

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

/// Columns from 2^30 are reserved for holes: a first set naming one is refused,
/// so a real column is never taken for a hole.
#[test]
fn reserved_hole_columns_are_refused() {
    let big = 1usize << 30;
    let deck = format!("Deck r\nStore v1 = 1\nFirst set\n+ v1 v{big} > v1\nresult v1\nSecond set\nend\n");
    let e = babbage::cardsets::read(&deck).err().expect("refused");
    assert!(e.contains("reserved for holes"), "{e}");
    let ok = format!(
        "Deck r\nStore v1 = 1\nFirst set\n+ v1 v{} > v1\nresult v1\nSecond set\nend\n",
        big - 1
    );
    assert!(babbage::cardsets::read(&ok).is_ok());
}
