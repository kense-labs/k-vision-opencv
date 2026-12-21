---- MODULE Contract ----
\* sync: 131d10dac55cdfede169a6e373afe1c9f3808329
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@131d10d
\* anchor accepted: verification/model.k:5@131d10d
\* anchor post: verification/model.k:5@131d10d
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,6,9}
Observed == {3,6,9}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@131d10d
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
