---- MODULE Contract ----
\* sync: b2e7bac017c4a9f2d9bc95878cf3e0e1de9c31d9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b2e7bac
\* anchor accepted: verification/model.k:5@b2e7bac
\* anchor post: verification/model.k:5@b2e7bac
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,9,10,13,14}
Observed == {5,6,9,10,13,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b2e7bac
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
