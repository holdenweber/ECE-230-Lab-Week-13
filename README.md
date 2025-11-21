# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Summary
In this lab we learned how to create a Moore State Machine
in Verilog. We learned how to create the 3 Y k-maps
for the state machine. 

## Lab Questions

### Compare and contrast One Hot and Binary encodings
One Hot encoding uses N D-FFs per state. This means 
that for our state machine, we need 5 D-FFs. For the 
Binary encodings method, it requires log base 2 of N 
states for flip-flops. 

### Which method did your team find easier, and why?
We found that the One Hot Encoding was easier because 
it did not require any complex binary simplification. 
The setup and solve for the binary encoding was 
more complicated than the entirety of the One Hot
method of doing it. 

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
In the condition of having limited flip-flops, the Binary Encoding method would be better 
because it requires way less flip-flops. We would need either N flip-flops for the One Hot, or log base 2 of N
flip-flops to complete the state machine. 

