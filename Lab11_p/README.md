# Lab 11 - Counters and Dividers

In this lab, we learned how to make clock dividers from two types of counters.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names
Aaron Easterday, Daniel Toronto

## Summary
We used two different types of counters and dividers to think about efficiency and which is better in which case.

## Lab Questions

### 1 - Why does the Modulo Counter actually divide clocks by 2 * Count?
It divides clocks by 2 because it uses T-flipflops to with every flip flop being a new count. first one divides by 2 first 2 by 4, first 3 by 6. 

### 2 - Why does the ring counter's output go to all 1s on the first clock cycle?
The ring counter goes to all 1s because it is a down counter and it counts in a loop with 0 connecting directly back to 7.

### 3 - What width of ring counter would you use to get to an output of ~1KHz?
To get from 100 MHz to 1000 Hz you need a 100,000 bit ring counter so that 100 MHz / .1 MHz = 1 kHz.
