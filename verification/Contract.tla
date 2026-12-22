---- MODULE Contract ----
\* sync: eb1b0b7d4a44f2ca3b73e4906657d8bd5ecf8f65
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@eb1b0b7
\* anchor accepted: verification/model.k:5@eb1b0b7
\* anchor post: verification/model.k:5@eb1b0b7
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,9,10,13,14,21}
Observed == {5,6,9,10,13,14,21}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@eb1b0b7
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
