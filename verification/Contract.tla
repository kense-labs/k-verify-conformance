---- MODULE Contract ----
\* sync: 87a97cedd218ec12d713957ad4ef25d439798545
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@87a97ce
\* anchor accepted: verification/model.k:5@87a97ce
\* anchor post: verification/model.k:5@87a97ce
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6}
Observed == {6}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@87a97ce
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
