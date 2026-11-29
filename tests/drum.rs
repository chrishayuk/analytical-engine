//! The drums and the first cards as control machines (src/drum.rs): which decks
//! each can order, what they compute, and the comparison with the dated card
//! configurations of src/sketch.rs.

use babbage::drum::{accepts, run, Medium, DRUM_DECKS, MEDIA};
use babbage::sketch::{expected, read, Deck, DECKS};

fn medium(key: &str) -> &'static Medium {
    MEDIA.iter().find(|m| m.key == key).unwrap()
}

fn all_decks() -> Vec<Deck> {
    // a deck without its own Stop is stopped after 1000 cards: under the drum it would run on
    DRUM_DECKS.iter().chain(DECKS.iter()).map(|(_, t)| { let mut d = read(t).unwrap(); d.stop_cards = d.stop_cards.min(1000); d }).collect()
}

/// The drum decks run as endless tables, with the results they expect, under
/// every medium that accepts them.
#[test]
fn drum_decks_run_as_tables() {
    for (name, t) in DRUM_DECKS {
        let d = read(t).unwrap();
        for m in MEDIA.iter().filter(|m| accepts(m, &d).is_ok()) {
            let o = run(m, &d).unwrap();
            assert!(!o.halted, "{name} under {} halted", m.key);
            assert_eq!(expected(&d, &o), Vec::<String>::new(), "{name} under {}", m.key);
        }
    }
    let rep = read(DRUM_DECKS[2].1).unwrap();
    assert!(accepts(medium("drum-1835"), &rep).unwrap_err().contains("7 Mar 1836"));
}

/// Which decks each medium accepts. On the sources read, the drums of 1836 and
/// the first cards accept exactly the same decks and compute the same results;
/// the great drum of 1835 accepts a subset (no repeated operation).
#[test]
fn drums_and_first_cards_order_the_same_decks() {
    let (d35, d36, c36) = (medium("drum-1835"), medium("drums-1836"), medium("cards-1836"));
    let mut accepted = vec![];
    for d in all_decks() {
        let (a, b, c) = (accepts(d35, &d).is_ok(), accepts(d36, &d).is_ok(), accepts(c36, &d).is_ok());
        assert_eq!(b, c, "{}: drums 1836 and first cards differ", d.name);
        assert!(!a || b, "{}: the 1835 drum accepts what the 1836 drums do not", d.name);
        if b {
            let (x, y) = (run(d36, &d).unwrap(), run(c36, &d).unwrap());
            assert_eq!(x.results.iter().map(|v| v.to_string()).collect::<Vec<_>>(),
                       y.results.iter().map(|v| v.to_string()).collect::<Vec<_>>(), "{}", d.name);
            accepted.push((d.name.clone(), a));
        }
    }
    let names: Vec<_> = accepted.iter().map(|(n, a)| format!("{n}{}", if *a { "" } else { " (1836 only)" })).collect();
    assert_eq!(names, [
        "drum-differences-1835", "drum-iterate-1836", "drum-multiply-table-1836 (1836 only)", "multiply-1836 (1836 only)",
    ]);
}

/// Every deck of the 1837–1838 suite that the drums refuse is refused for a
/// card they lack: a combinatorial or backing card, or a choice on a result.
#[test]
fn what_the_drums_lack() {
    for (name, t) in DECKS {
        let d = read(t).unwrap();
        if let Err(e) = accepts(medium("cards-1836"), &d) {
            assert!(e.contains("combinatorial") || e.contains("backing") || e.contains("result of the mill"), "{name}: {e}");
        }
    }
}

/// A deck the drum accepts never halts of itself: it recommences.
#[test]
fn the_cycle_does_not_end_itself() {
    let mut d = read(DECKS.iter().find(|d| d.0 == "multiply-1836").unwrap().1).unwrap();
    d.stop_cards = 100;
    let o = run(medium("drums-1836"), &d).unwrap();
    assert!(!o.halted);
    assert!(o.stopped.unwrap().contains("cards"));
}
