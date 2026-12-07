% Lab: Populate a knowledge base using logic
% Abdullah Maqbool
% Ellyse Perry - runs in her next T20I innings
% Rules are taken from my decision tree in Altair AI Studio (depth 3, min leaf size 10)

% ---------- facts ----------
% one innings from my test data (India, 15 Feb 2026, she scored 20)
% change these values to test another innings
opposition(india).
home_away(home).
batting_position(4).
balls_per_inn_before(17.32).

% ---------- rules ----------
% my data has numbers, so first check which side of the split it falls
position(top_order) :- batting_position(P), P =< 5.5.
position(lower_order) :- batting_position(P), P > 5.5.

balls_faced(high) :- balls_per_inn_before(B), B > 17.095.
balls_faced(low) :- balls_per_inn_before(B), B =< 17.095.

% decision tree - one rule for each leaf
predicted_runs(10.75) :- position(lower_order).
predicted_runs(18.24) :- position(top_order), balls_faced(high).
predicted_runs(32.04) :- position(top_order), balls_faced(low).

% runs to class, same as run_class in my dataset (low 0-14, medium 15-39, high 40+)
score(low) :- predicted_runs(R), R < 15.
score(medium) :- predicted_runs(R), R >= 15, R < 40.
score(high) :- predicted_runs(R), R >= 40.

% final answer
decision(X) :- score(X).

% queries:
% decision(X).        -> X = medium
% predicted_runs(R).  -> R = 18.24
