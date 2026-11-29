//! The drums (Bromley's "super barrels") as a control machine, beside the first
//! punched cards: what each could order, on the semantics the sources give
//! (`docs/super-barrels.md`; the three surveys in `sources/notes/`).
//!
//! What the sources specify, for the great drum of 1835 and the store and mill
//! drums of February–June 1836, and what the model therefore does:
//! - a fixed sequence of steps, set by hand from the formula (history; Vol II
//!   p 5, 6 Nov 1835): the deck's cards, in order;
//! - one step per operation, taken when the operation ends: "Each operation at
//!   its end tells the G.t Drum to move" (Vol XIII p 140, 24 July 1835);
//!   "completed in the mill … before proceeding to another operation" (Vol II
//!   p 120, 23 May 1836): one card after another, nothing concurrent;
//! - at each step, transfers to and from the store and the operation in the
//!   mill: "the large drum decided when any operation was to be performed and
//!   what quantities were to be concerned" (history image 89); "Drums of Store
//!   only cause giving off or receiving … Drums of Mill always indicate
//!   operations" (p 120): an operation card with its variable cards;
//! - after the last step, back to the first: "After all op.ns are done G.t Drum
//!   backs and recommences" (Vol XIII p 141): the cycle never ends of itself.
//!
//! Not specified, so not in the model (and not excluded by it): anything that
//! reads a result of the mill (none found at drum level, three surveys); a
//! repetition of part of the sequence, or a counted one (none found); how a
//! whole run stops (not found: the run is stopped from outside, after so many
//! results, as the table decks of `sketch.rs` are). These are readings B and C
//! of `docs/super-barrels.md`, open.
//!
//! Sequential execution is a modelling restriction, from "before proceeding to
//! another operation" (p 120); it is not a finding that no machinery of the
//! engine worked concurrently (store and mill drums may well have moved
//! together within a step).
//!
//! How a run ends is kept in three kinds (`Ending`): it never halts of itself;
//! it is stopped from outside after so many results or steps (an observation
//! limit, not a mechanism: how Babbage's runs stopped is not found); or an
//! operation the mill cannot do fails it, and what the run gave off before
//! the failure is kept. The `Trap halts` of `sketch.rs` (Model D, a project
//! assumption) is not used here. Steps are counted without the return to the
//! first step, which is the drum's backing, not a step of the formula; the
//! returns are counted apart, as completed cycles.
//!
//! Capacity is kept apart from what can be ordered, and only one part of it is
//! modelled. `store_drum_load` counts, for each variable, the studs one cycle
//! needs on the store drums, as Vol II p 129 (June 1836) counts them ("one set
//! of studs for giving off / one — receiving"); `fits_store_drums` compares
//! that with a supposed number per variable (Babbage's "Sup. 200 operations on
//! each variable" is a supposition, not a design figure). This is the store
//! drums only: the mill drums, the great drum of 1835, and the capacity of the
//! drum system as a whole are not modelled, and no source read gives them.
//! Cards have no such limit in the model ("The extent of formulae is almost
//! unbounded", history image 86).
//!
//! The media of July 1835 and February 1836 order the same decks here, as do
//! those of March 1836 and the first cards. Both equalities are consequences
//! of the present reading of the sources (the media are given the same rules
//! because the pages read describe the same cycle), not established
//! historical equivalences.
//!
//! The first cards (30 June – 10 July 1836) are given the same semantics,
//! because that is what their sources say: "a substitute for the Drums"
//! (Vol II p 146), "the Jacard paste board will circulate" (history image 86),
//! cards "direct a series of operations and then recommence with the first"
//! (Vol II p 150). What the sources give as different is extent ("almost
//! unbounded"), setting (punching, not studs), and keeping a formula once
//! verified; none of these is a difference in what can be ordered, and the
//! model does not represent them except as the length of a deck.
//!
//! The mill's repetition of one operation "a given variable number of times"
//! (Vol 2 p 84, 7 Mar 1836) dates from the drums of 1836. It is a mill
//! ability, so a drum step, or a card, can call it; the great drum of 1835
//! comes before it and cannot. The comparison is run by reusing `sketch.rs`:
//! the deck's cards are followed by an unconditional return to the first card,
//! which is the drum's (and the first cards') recommencing, not a backing card
//! of 1837.

use crate::sketch::{run_partial, Card, Config, Deck, Outcome, Src};
use std::collections::BTreeMap;

pub struct Medium {
    pub key: &'static str,
    pub date: &'static str,
    pub what: &'static str,
    pub source: &'static str,
    /// The mill's repetition of one operation (7 Mar 1836).
    pub repeat_op: bool,
    pub capacity: Capacity,
}

/// How long a formula the medium holds: kept apart from what it can order.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Capacity {
    /// Studs on store drums, one per giving off or receiving of a variable in
    /// a cycle (Vol II p 129); the number a drum holds is not known.
    Drum,
    /// "The extent of formulae is almost unbounded" (history image 86).
    Unbounded,
}

/// How a run ended.
#[derive(Clone, Debug, PartialEq, Eq)]
pub enum Ending {
    /// Stopped from outside after so many results or cards: an observation
    /// limit of the model, not a mechanism of the engine.
    Stopped(String),
    /// An operation the mill cannot do (division by zero, a bad count).
    Failed(String),
}

pub const MEDIA: &[Medium] = &[
    Medium {
        key: "drum-1835",
        date: "July 1835",
        what: "the great drum",
        source: "Vol XIII pp 140-141 (24 July 1835); history images 89-90: steps once per operation, names the quantities and the operation, backs and recommences",
        repeat_op: false,
        capacity: Capacity::Drum,
    },
    Medium {
        key: "drums-1836-02",
        date: "February 1836",
        what: "store and mill drums under one great wheel",
        source: "Vol II p 65 (16 Feb 1836): the great central drum given up for small drums; p 120 (23 May 1836) for their jobs; nothing on what they order changes",
        repeat_op: false,
        capacity: Capacity::Drum,
    },
    Medium {
        key: "drums-1836-03",
        date: "from 7 March 1836",
        what: "the same drums, with the mill's repetition of one operation",
        source: "as February 1836, and Vol 2 p 84 (7 Mar 1836): an operation repeated a given variable number of times, a mill ability",
        repeat_op: true,
        capacity: Capacity::Drum,
    },
    Medium {
        key: "cards-1836",
        date: "30 June - 10 July 1836",
        what: "the first cards",
        source: "Vol II p 146 (30 June 1836), p 150 (10 July 1836); history image 86: a substitute for the drums; circulate; recommence with the first",
        repeat_op: true,
        capacity: Capacity::Unbounded,
    },
];

pub const DRUM_DECKS: &[(&str, &str)] = &[
    (
        "drum-differences-1835",
        include_str!("../control/drum/differences-1835.txt"),
    ),
    ("drum-iterate-1836", include_str!("../control/drum/iterate-1836.txt")),
    (
        "drum-multiply-table-1836",
        include_str!("../control/drum/multiply-table-1836.txt"),
    ),
];

/// Whether the medium can order every card the deck uses; the first it cannot,
/// if not.
pub fn accepts(m: &Medium, d: &Deck) -> Result<(), String> {
    if d.wheels.is_some() {
        return Err("combinatorial wheels (Dec 1837)".into());
    }
    for (i, c) in d.cards.iter().enumerate() {
        let n = i + 1;
        match c {
            Card::Op { .. } | Card::Result { .. } => {}
            Card::Repeat { .. } if m.repeat_op => {}
            Card::Repeat { .. } => return Err(format!("card {n}: one operation repeated a number of times (7 Mar 1836)")),
            Card::Set(_) => return Err(format!("card {n}: a combinatorial card, a computed count (Dec 1837)")),
            Card::Back { .. } => {
                return Err(format!(
                    "card {n}: a backing card, repeating part of the sequence (sets of cards passing different numbers of times are described from 31 July 1836)"
                ))
            }
            Card::BackIf { .. } | Card::AheadIf { .. } => {
                return Err(format!(
                    "card {n}: a course of the cards chosen by a result of the mill (in the published accounts, 1842-43; not found at drum level)"
                ))
            }
        }
    }
    Ok(())
}

/// A run of a deck under a medium.
pub struct DrumRun {
    /// Results given off, store, mill counts: up to the stop, or up to the
    /// failure.
    pub outcome: Outcome,
    pub ending: Ending,
    /// Steps of the formula taken, the returns to the first step not counted.
    pub steps: usize,
    /// Returns to the first step: completed cycles.
    pub cycles: usize,
}

/// Run the deck as a recommencing cycle. It never ends of itself: the run is
/// stopped from outside (the deck's `Stop`, counted in results or in steps of
/// the formula, or the default limit of steps), or failed by an operation the
/// mill cannot do. `Err` is a refusal: the medium cannot order the deck.
pub fn run(m: &Medium, d: &Deck) -> Result<DrumRun, String> {
    accepts(m, d)?;
    let len = d.cards.len();
    let mut cards = d.cards.clone();
    cards.push(Card::Back {
        to: 0,
        label: "recommence".into(),
        counted: false,
    });
    // The host counts the return as a card: n steps of the formula are
    // n + ⌊n / L⌋ cards (formal/Babbage/Drum.lean, `trace_equiv`). The limit is
    // given in steps, so it is converted: after n steps, every cycle completed
    // by them has had its return.
    let stop_cards = d.stop_cards.saturating_add(d.stop_cards / len);
    let cycle = Deck {
        name: d.name.clone(),
        title: d.title.clone(),
        letters: d.letters.clone(),
        store: d.store.clone(),
        rows: d.rows.clone(),
        wheels: None,
        stop_results: d.stop_results,
        stop_cards,
        trap: false,
        expect: d.expect.clone(),
        cards,
    };
    // The host machine needs an unconditional return to card 0, which its
    // December 1837 configuration has; the drum's acceptance above has already
    // refused every card that configuration would add.
    let host = Config {
        key: m.key,
        date: m.date,
        source: m.source,
        backing: true,
        any_target: false,
        set_in_group: false,
        cond_back: false,
        cond_skip: false,
        found: true,
    };
    let (outcome, r) = run_partial(&host, &cycle, false);
    // the return to card 0 is the cycle, so the run cannot pass its last card
    assert!(
        !outcome.halted && outcome.trapped.is_none(),
        "a recommencing cycle halted"
    );
    let cycles = outcome.backings;
    let steps = outcome.cards - cycles;
    let ending = match r {
        Err(e) => Ending::Failed(e),
        Ok(()) if d.stop_results.is_some_and(|n| outcome.results.len() >= n) => {
            Ending::Stopped(format!("stopped after {} results", outcome.results.len()))
        }
        Ok(()) => Ending::Stopped(format!("stopped after {steps} steps")),
    };
    Ok(DrumRun {
        outcome,
        ending,
        steps,
        cycles,
    })
}

/// Studs needed on the store drums for one cycle, by variable: one for each
/// giving off of the variable to the mill and one for each receiving of a
/// result (Vol II p 129, "one set of studs for giving off / one — receiving").
/// A repeated operation gives off and receives once: the repetition is the
/// mill's.
pub fn store_drum_load(d: &Deck) -> BTreeMap<usize, usize> {
    let mut load = BTreeMap::new();
    let give = |s: &Src, load: &mut BTreeMap<usize, usize>| {
        if let Src::Col(c) = s {
            *load.entry(*c).or_insert(0) += 1;
        }
    };
    for card in &d.cards {
        match card {
            Card::Op { a, b, to, .. } => {
                give(a, &mut load);
                give(b, &mut load);
                for c in to {
                    *load.entry(*c).or_insert(0) += 1;
                }
            }
            Card::Repeat { col, b, n, .. } => {
                *load.entry(*col).or_insert(0) += 2;
                give(b, &mut load);
                give(n, &mut load);
            }
            Card::Result { col, .. } => *load.entry(*col).or_insert(0) += 1,
            _ => {}
        }
    }
    load
}

/// Whether the deck's store-drum studs fit `per_variable` studs for each
/// variable: the variables that do not fit, if not. Cards always fit. The
/// mill drums and the drum system as a whole are not checked.
pub fn fits_store_drums(m: &Medium, d: &Deck, per_variable: usize) -> Result<(), Vec<(usize, usize)>> {
    if m.capacity == Capacity::Unbounded {
        return Ok(());
    }
    let over: Vec<_> = store_drum_load(d)
        .into_iter()
        .filter(|&(_, n)| n > per_variable)
        .collect();
    if over.is_empty() {
        Ok(())
    } else {
        Err(over)
    }
}
