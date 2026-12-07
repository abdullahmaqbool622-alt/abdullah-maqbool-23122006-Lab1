# KB Lab - Ellyse Perry runs

Abdullah Maqbool

For my term project I made a decision tree in Altair AI Studio that predicts how many runs Ellyse Perry will score in her next T20I innings. In this lab I took the rules from that tree and put them in a Prolog knowledge base and ran it on SWISH.

## What's in here

- `perry_kb.pl` - knowledge base made from my regression tree (the main one)
- `perry_classifier_kb.pl` - knowledge base made from my classification tree
- `data/` - my dataset (101 T20I innings from Cricsheet) and the next innings I predicted
- `perry_classification_tree.rmp` - my Altair process for the classification tree
- `screenshots/` - Altair and SWISH screenshots

## The tree

In Altair I used a Decision Tree with runs as the label, max depth 3 and min leaf size 10. I split the data 80/20 with linear sampling, so it learns from her older 81 innings and gets tested on the newest 20.

This is the tree I got:

```
batting_position > 5.5 ?
  yes -> 10.75 runs
  no  -> balls_per_inn_before > 17.095 ?
           yes -> 18.24 runs
           no  -> 32.04 runs
```

Each path from top to bottom is one rule. For example the middle one says if she bats in the top order and she faces more than 17.095 balls per innings, she scores about 18 runs. In Prolog that is:

```prolog
predicted_runs(18.24) :- position(top_order), balls_faced(high).
```

In the lab example the values were words (sunny, high) but my data has numbers, so I wrote 4 extra rules that check which side of 5.5 and 17.095 the number is. I also added 3 rules at the end to turn runs into low / medium / high, same bins as the run_class column in my dataset (0-14, 15-39, 40+).

The facts are one innings from my test data (batting position 4, 17.32 balls per innings). If I want to test another innings I just change the facts.

## Running it

Paste `perry_kb.pl` in SWISH (Create a Program), then in the query box:

```
decision(X).
```

It gives `X = medium` and `predicted_runs(R).` gives 18.24. If I change batting_position to 9 it gives low.

## Results

On the 20 test innings my tree got MAE 14.61 and RMSE 19.04. If I just guess her average every time the MAE is 15.60, so the tree is a little better but not by much.

When I turn the predicted runs into classes the accuracy is 40%, and just guessing "Low" every time gets 45%. Almost every test innings ends up in the 18.24 leaf so the model keeps saying medium.

I also made a classification tree in Altair with run_class as the label (gain_ratio, depth 3, min leaf 5). I removed the runs column so it can't cheat. After pruning it only kept one split: last5_avg_runs > 9.5 means Low, otherwise Medium. Accuracy was 45%, the same as the baseline, because her last 5 average was above 9.5 in every test innings. Those rules are in `perry_classifier_kb.pl`.

Before this I tried depth 5 and it overfitted (7 leaves and some rules didn't make sense), that's why I kept depth 3.

Honestly the model is not great. One innings in cricket is very random and 81 innings is not a lot of data.

## Notes for myself

- `:-` means if and `,` means and. The rule is true when everything after `:-` is true.
- The tree learns the pattern, Prolog stores it as rules, and the query does the reasoning. That's deduction (modus ponens).
- My rules can't both be true at once (`=< 5.5` and `> 5.5`) so decision(X) only gives one answer.
