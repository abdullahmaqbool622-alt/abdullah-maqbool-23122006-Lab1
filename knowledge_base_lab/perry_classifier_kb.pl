% Lab: knowledge base from my classification tree
% Abdullah Maqbool - Ellyse Perry T20I
% Classification tree in Altair AI Studio: label = run_class, gain_ratio, depth 3, min leaf 5
% after pruning the tree has only one question: last5_avg_runs > 9.5 ?

% ---------- facts ----------
% next innings (Pakistan, Dubai) - her average in the last 5 innings is 28.6
opposition(pakistan).
batting_position(9).
last5_avg_runs(28.6).

% ---------- rules ----------
form(good) :- last5_avg_runs(L), L > 9.5.
form(poor) :- last5_avg_runs(L), L =< 9.5.

% classification tree - one rule for each leaf
score(low) :- form(good).
score(medium) :- form(poor).

decision(X) :- score(X).

% queries:
% decision(X).   -> X = low
% change last5_avg_runs(28.6) to last5_avg_runs(5) -> X = medium
