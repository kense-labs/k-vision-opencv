---- MODULE Contract ----
\* sync: 4525e45d0420dabcfaa678fe18216b241a5369a3
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4525e45
\* anchor accepted: verification/model.k:5@4525e45
\* anchor post: verification/model.k:5@4525e45
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,6,9}
Observed == {3,6,9}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4525e45
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
