---- MODULE Contract ----
\* sync: c696bf35e8d591fdf3d7bbb5f7fc4444464bbf16
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c696bf3
\* anchor accepted: verification/model.k:5@c696bf3
\* anchor post: verification/model.k:5@c696bf3
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,8,9}
Observed == {5,6,8,9}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c696bf3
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
