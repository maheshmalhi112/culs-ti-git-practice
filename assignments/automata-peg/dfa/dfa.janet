# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# Choose your own representation of a DFA. The tests only call the three
# functions below and read the four example automata by name.

(defn accepts?

[dfa input]
(var state (dfa :start))
(var ok true)
(each byte input
  (when ok
    (def next (get-in dfa [:delta state byte]))
    (if (and (has-value? (dfa :alphabet) byte) next)
      (set state next)
      (set ok false))))
(and ok (has-value? (dfa :accept) state)))

(defn complete?
  "True when `dfa` has a transition for every state and every symbol of its alphabet."
  [dfa]
  (var result true)
  (each state (dfa :states)
    (each symbol (dfa :alphabet)
      (when (nil? (get-in dfa [:delta state symbol]))
        (set result false))))
  result)

(defn state-count
"The number of states of `dfa`."
[dfa]
(length (dfa :states)))


# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as
  {:states   [:even :odd]
   :alphabet [97 98]                 
   :start    :even
   :accept   [:even]
   :delta    {:even {97 :odd  98 :even}
              :odd  {97 :even  98 :odd}}})

# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
(def div-by-3
  {:states   [:r0 :r1 :r2]
   :alphabet [48 49]                 
   :start    :r0
   :accept   [:r0]
   :delta    {:r0 {48 :r0  49 :r1}
              :r1 {48 :r2  49 :r0}
              :r2 {48 :r1  49 :r2}}})

# Words that end with `ab`, over {a, b}. Minimal and complete.
(def ends-with-ab
  {:states   [:none :a :ab]
   :alphabet [97 98]                 
   :start    :none
   :accept   [:ab]
   :delta    {:none {97 :a  98 :none}
              :a    {97 :a  98 :ab}
              :ab   {97 :a  98 :none}}})

# Exactly the word `ab`, over {a, b}, with no dead state, so incomplete.
(def exactly-ab
  {:states   [:start :a :ab]
   :alphabet [97 98]                 
   :start    :start
   :accept   [:ab]
   :delta    {:start {97 :a}         
              :a     {98 :ab}        
              :ab    {}}})           
