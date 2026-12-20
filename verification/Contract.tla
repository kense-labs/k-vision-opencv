---- MODULE Contract ----
\* sync: 2fc38aa0df0a8e7e3878bfd5cc337ec9b8f00da3
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@2fc38aa
\* anchor accepted: verification/model.k:5@2fc38aa
\* anchor post: verification/model.k:5@2fc38aa
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {3,6,9}
Observed == {3,6,9}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@2fc38aa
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
