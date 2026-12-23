# After dark at the observatory

**February 2028 · Operations review**

The west dome filled its Saturday sessions in January. Before we add another night, we need to know how many seats went empty elsewhere.

~~~heatmap
title Where did we miss the target?
subtitle January attendance by room and night, in percentage points above or below target
columns Tue | Wed | Thu | Fri | Sat | Sun
row West dome | -8 | -3 | 2 | 9 | 14 | 5
row East dome | -12 | -6 | - | 4 | 11 | -3
row Planetarium | -4 | 0 | 6 | 12 | 8 | 2
row Rooftop terrace | - | -9 | -3 | 7 | 10 | -5
row Imaging lab | 4 | 1 | 0 | 3 | -2 | -7
~~~

The east dome closed for repairs on Thursdays. We left those sessions out of the average. **Zero** means we hit the target exactly.

## Can we fund another night?

The first estimate assumed a private bus. Sharing the museum shuttle and selling advance tickets covers the gap.

~~~waterfall
title Saturday pilot budget
subtitle Projected cash balance in thousands of dollars
start Reserve | 9.6
change Evening staff | -6.2
change Private bus | -4.8
change Heating | -1.1
total Before changes
change Shared shuttle savings | +2.5
change Advance sales | +4.2
change Equipment hire | 0
total Remaining reserve
~~~

> Keep the last bus available until the final observing group is back inside.

## Getting ready

The guide rehearsal overlaps the lighting check. Give each team a key to the dome.

~~~roadmap
title From rehearsal to opening night
subtitle Each column covers one week beginning on the date shown
periods Jan 24 | Jan 31 | Feb 7 | Feb 14 | Feb 21 | Feb 28
lane Visitor services
bar 1..3 | Recruit volunteer guides
bar 2..4 | Revise the night tour
milestone 4 | Sign-off
lane Facilities
bar 1..2 | Repair east shutter
bar 3..4 | Check lighting
bar 3 | Trial run
lane Transport
bar 2..3 | Confirm shuttle
bar 4..6 | Evening service
lane Box office
milestone 2 | On sale
bar 3..5 | Waitlist & refunds
milestone 6 | Review
~~~

### Handoff for Saturday

| Owner | Due | What the next team needs |
| --- | --- | --- |
| Facilities | Feb 10 | A clear route from the dome to the bus stop |
| Transport | Feb 17 | A timed run from the museum and back |
| Visitor services | Feb 18 | A signed route sheet for every guide |

The first public night is February 19. If clouds close the dome, offer guests
one of the three reserve nights before releasing those seats to the waitlist.

~~~calendar
month 2028-02
event 1 | Sales open
event 3..8 | Guide rehearsals
event 7..10 | Night lighting checks
event 8 | Key pickup
event 12 | Dry run
event 14..18 | School visits
event 17 | Bus trial
event 19 | First public night
event 24..26 | Reserve nights
event 28..29 | Check ticket receipts
event 29 | Debrief
~~~

### Decision on February 29

- [ ] Reconcile the ticket receipts against the shuttle invoice.
- [ ] Compare the pilot with January using $r = \frac{\text{seats filled}}{\text{seats offered}}$.
- [ ] Decide whether to keep both domes open in March.
