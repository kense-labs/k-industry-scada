---- MODULE Contract ----
\* sync: f132d493b7574e566c949268ec7def55c13ad9a9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f132d49
\* anchor accepted: verification/model.k:5@f132d49
\* anchor post: verification/model.k:5@f132d49
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,6,10}
Observed == {2,6,10}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f132d49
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
