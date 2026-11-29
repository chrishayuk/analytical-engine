//! The drums and the first cards as control machines (src/drum.rs): which decks
//! each can order, what they compute, how runs end, capacity kept apart, and
//! the comparison with the dated card configurations of src/sketch.rs.

use babbage::drum::{accepts, fits_store_drums, run, store_drum_load, Ending, Medium, DRUM_DECKS, MEDIA};
use babbage::sketch::{expected, read, Deck, DECKS};

fn medium(key: &str) -> &'static Medium {
    MEDIA.iter().find(|m| m.key == key).unwrap()
}

fn all_decks() -> Vec<Deck> {
    // a deck without its own Stop is stopped after 1000 cards: under the drum it would run on
    DRUM_DECKS
        .iter()
        .chain(DECKS.iter())
        .map(|(_, t)| {
            let mut d = read(t).unwrap();
            d.stop_cards = d.stop_cards.min(1000);
            d
        })
        .collect()
}

/// The drum decks run as endless tables, stopped from outside, with the
/// results they expect, under every medium that accepts them.
#[test]
fn drum_decks_run_as_tables() {
    for (name, t) in DRUM_DECKS {
        let d = read(t).unwrap();
        for m in MEDIA.iter().filter(|m| accepts(m, &d).is_ok()) {
            let r = run(m, &d).unwrap();
            assert!(
                matches!(r.ending, Ending::Stopped(ref s) if s.contains("results")),
                "{name} under {}: {:?}",
                m.key,
                r.ending
            );
            assert_eq!(expected(&d, &r.outcome), Vec::<String>::new(), "{name} under {}", m.key);
        }
    }
    let rep = read(DRUM_DECKS[2].1).unwrap();
    for k in ["drum-1835", "drums-1836-02"] {
        assert!(accepts(medium(k), &rep).unwrap_err().contains("7 Mar 1836"), "{k}");
    }
    assert!(accepts(medium("drums-1836-03"), &rep).is_ok());
}

/// Which decks each medium accepts. Under the present reading of the sources
/// (not an established historical equivalence): the great drum of 1835 and the
/// drums of February 1836 order the same decks; from March 1836 the mill's
/// repeated operation is added; the first cards order exactly what the drums
/// of March 1836 order, with the same results, endings and step counts. (Built
/// in: the media differ only in the flag for the repeated operation and in
/// capacity; the general statement is formal/Babbage/Drum.lean.)
#[test]
fn drums_and_first_cards_order_the_same_decks() {
    let keys = ["drum-1835", "drums-1836-02", "drums-1836-03", "cards-1836"];
    let mut table = vec![];
    for d in all_decks() {
        let ok: Vec<bool> = keys.iter().map(|k| accepts(medium(k), &d).is_ok()).collect();
        assert_eq!(ok[0], ok[1], "{}", d.name);
        assert_eq!(ok[2], ok[3], "{}", d.name);
        assert!(!ok[1] || ok[2], "{}", d.name);
        if ok[2] {
            let x = run(medium("drums-1836-03"), &d).unwrap();
            let y = run(medium("cards-1836"), &d).unwrap();
            assert_eq!(
                (&x.ending, x.steps, x.cycles),
                (&y.ending, y.steps, y.cycles),
                "{}",
                d.name
            );
            let (x, y) = (x.outcome, y.outcome);
            assert_eq!(
                x.results.iter().map(|v| v.to_string()).collect::<Vec<_>>(),
                y.results.iter().map(|v| v.to_string()).collect::<Vec<_>>(),
                "{}",
                d.name
            );
            table.push(format!("{}{}", d.name, if ok[0] { "" } else { " (from Mar 1836)" }));
        }
    }
    assert_eq!(
        table,
        [
            "drum-differences-1835",
            "drum-iterate-1836",
            "drum-multiply-table-1836 (from Mar 1836)",
            "multiply-1836 (from Mar 1836)"
        ]
    );
}

/// Every deck of the 1836–1843 card suite that the first cards refuse is
/// refused for a card they lack: a backing card (repeating part of the
/// sequence, described from 31 July 1836), a combinatorial card (a computed
/// count, Dec 1837), or a course chosen by a result of the mill (1842–43).
#[test]
fn what_the_drums_lack() {
    for (name, t) in DECKS {
        let d = read(t).unwrap();
        if let Err(e) = accepts(medium("cards-1836"), &d) {
            assert!(
                e.contains("combinatorial") || e.contains("31 July 1836") || e.contains("result of the mill"),
                "{name}: {e}"
            );
        }
    }
}

/// How runs end: never of themselves; stopped from outside; or failed by an
/// operation the mill cannot do, keeping what was given off before, and
/// distinguished from a refusal. Steps are counted without the returns.
#[test]
fn endings() {
    let mut d = read(DECKS.iter().find(|d| d.0 == "multiply-1836").unwrap().1).unwrap();
    d.stop_cards = 100; // two steps: the repeated addition and the result
    let r = run(medium("drums-1836-03"), &d).unwrap();
    assert!(!r.outcome.halted);
    assert_eq!(r.ending, Ending::Stopped("stopped after 100 steps".into()));
    assert_eq!((r.steps, r.cycles, r.outcome.results.len()), (100, 50, 50));

    // 12 ÷ 3, 12 ÷ 2, 12 ÷ 1, then 12 ÷ 0 fails: three results kept
    let div = read("Deck div0\nStore v1 = 12, v2 = 3\nStop 9 results\nCards\n÷ v1 v2 > v3\nresult v3\n− v2 1 > v2\n")
        .unwrap();
    let r = run(medium("drum-1835"), &div).unwrap();
    assert!(
        matches!(r.ending, Ending::Failed(ref e) if e.contains("division by zero")),
        "{:?}",
        r.ending
    );
    assert_eq!(
        r.outcome.results.iter().map(|v| v.to_string()).collect::<Vec<_>>(),
        ["4", "6", "12"]
    );
    assert_eq!((r.steps, r.cycles), (10, 3), "nine steps, then the failing tenth");

    let back = read(DECKS.iter().find(|d| d.0 == "sum-1837").unwrap().1).unwrap();
    assert!(run(medium("cards-1836"), &back).is_err(), "a refusal is not a run");
}

/// Capacity, apart from what can be ordered: studs per variable on the store
/// drums (Vol II p 129's way of counting), against a supposed number per
/// variable; cards hold any length.
#[test]
fn capacity_is_not_expressiveness() {
    let d = read(DRUM_DECKS[0].1).unwrap(); // x³ by differences
    let load = store_drum_load(&d);
    // v1: give off, receive, result; v2: twice given off, once received; v3 likewise; v4 once given off
    assert_eq!(load.into_iter().collect::<Vec<_>>(), [(1, 3), (2, 3), (3, 3), (4, 1)]);
    assert!(fits_store_drums(medium("drum-1835"), &d, 200).is_ok());
    assert_eq!(
        fits_store_drums(medium("drum-1835"), &d, 2),
        Err(vec![(1, 3), (2, 3), (3, 3)])
    );
    assert!(fits_store_drums(medium("cards-1836"), &d, 2).is_ok());
    // the same deck is accepted (can be ordered) whatever the capacity
    assert!(accepts(medium("drum-1835"), &d).is_ok());
}
