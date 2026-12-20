---- MODULE Contract ----
\* sync: 37d08bf8a1bcfa2f147378fc90affd6da7a983f5
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@37d08bf
\* anchor accepted: verification/model.k:5@37d08bf
\* anchor post: verification/model.k:5@37d08bf
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,7,8,9,12,13,14}
Observed == {2,3,4,7,8,9,12,13,14}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@37d08bf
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
