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

use crate::sketch::{run_model, Card, Config, Deck, Outcome};

pub struct Medium {
    pub key: &'static str,
    pub date: &'static str,
    pub what: &'static str,
    pub source: &'static str,
    /// The mill's repetition of one operation (7 Mar 1836).
    pub repeat_op: bool,
}

pub const MEDIA: &[Medium] = &[
    Medium {
        key: "drum-1835",
        date: "July 1835",
        what: "the great drum",
        source: "Vol XIII pp 140-141 (24 July 1835); history images 89-90: steps once per operation, names the quantities and the operation, backs and recommences",
        repeat_op: false,
    },
    Medium {
        key: "drums-1836",
        date: "February-June 1836",
        what: "store and mill drums under one great wheel",
        source: "Vol II p 65 (16 Feb 1836), p 120 (23 May 1836); the mill's repetition of one operation, Vol 2 p 84 (7 Mar 1836)",
        repeat_op: true,
    },
    Medium {
        key: "cards-1836",
        date: "30 June - 10 July 1836",
        what: "the first cards",
        source: "Vol II p 146 (30 June 1836), p 150 (10 July 1836); history image 86: a substitute for the drums; circulate; recommence with the first",
        repeat_op: true,
    },
];

pub const DRUM_DECKS: &[(&str, &str)] = &[
    ("drum-differences-1835", include_str!("../control/drum/differences-1835.txt")),
    ("drum-iterate-1836", include_str!("../control/drum/iterate-1836.txt")),
    ("drum-multiply-table-1836", include_str!("../control/drum/multiply-table-1836.txt")),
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
            Card::Set(_) => return Err(format!("card {n}: a combinatorial card (Dec 1837)")),
            Card::Back { .. } => return Err(format!("card {n}: a backing card to part of the sequence or counted (from 31 July 1836 on cards)")),
            Card::BackIf { .. } | Card::AheadIf { .. } => {
                return Err(format!("card {n}: a course chosen by a result of the mill (not found before 1843)"))
            }
        }
    }
    Ok(())
}

/// Run the deck as a recommencing cycle. It never ends of itself; the deck's
/// `Stop` ends it from outside.
pub fn run(m: &Medium, d: &Deck) -> Result<Outcome, String> {
    accepts(m, d)?;
    let mut cards = d.cards.clone();
    cards.push(Card::Back { to: 0, label: "recommence".into(), counted: false });
    let cycle = Deck {
        name: d.name.clone(),
        title: d.title.clone(),
        letters: d.letters.clone(),
        store: d.store.clone(),
        rows: d.rows.clone(),
        wheels: None,
        stop_results: d.stop_results,
        stop_cards: d.stop_cards,
        trap: d.trap,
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
    run_model(&host, &cycle, d.trap)
}
