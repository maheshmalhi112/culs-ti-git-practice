# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: I store a DFA as a struct with five fields: :states, :alphabet, :delta, :start, and :accept.
Q is :states, a list of keywords such as [:even :odd].
Σ is :alphabet, a list of byte numbers such as [97 98], because Janet reads strings byte by byte.
δ is :delta, a nested table from state to (byte → next state); a missing entry means no transition.
q₀ is :start and F is :accept, a list of accepting states.
This keeps all the information for a DFA in one place, making the design simple and allowing the same `accepts?` function to work with any DFA.

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer: The empty word has no symbols, so the automaton reads nothing and stays in its start state.
In even-as it ends in :even (zero a's is an even number), and :even is accepting.
In div-by-3 it ends in :r0 (the empty word has value 0, and 0 mod 3 = 0), and :r0 is accepting.
So both automata accept the empty word.

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer:On paper I add a dead state :dead that is not accepting.
Four transitions lead to it: :start on b, :a on a, :ab on a, and :ab on b.
From :dead, both a and b loop back to :dead, so the automaton becomes complete.

A language over Σ is a set of words made only of symbols from Σ.
A word with a byte outside Σ (for example "abc") cannot be in that set,
so the correct answer to "is it in the language?" is simply false.
Raising an error would treat such a word as a program failure instead of a normal "no",
so rejecting is consistent with the definition.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer:Each pair of states can be told apart by some word, so no two states can be merged:
- :r0 and :r1: the empty word is accepted from :r0 and rejected from :r1.
- :r0 and :r2: the empty word is accepted from :r0 and rejected from :r2.
- :r1 and :r2: the word "1" is accepted from :r1 (it goes to :r0) and rejected from :r2 (it stays in :r2).
Since all three states are pairwise distinguishable, div-by-3 needs at least 3 states.

Sources and help used (if any):I used an AI assistant (Claude) for explanations and guidance while working on this task.
