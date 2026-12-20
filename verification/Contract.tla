---- MODULE Contract ----
\* sync: 5eca7ec395b50dc68419a20c316816746b6c60e9
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@5eca7ec
\* anchor accepted: verification/model.k:5@5eca7ec
\* anchor post: verification/model.k:5@5eca7ec
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6}
Observed == {4,6}
PostOK == {1,2,3,4,5,6}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@5eca7ec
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
