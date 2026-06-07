-module(calculator).

%% setup
%% this tells Erlang which functions can be used from outside this file for the basic functioning
%% the numbers (like /0 or /2) mean how many pieces of data the function needs (you don't need any to start, but each operation needs 2)
-export([start/0, add/2, subtract/2, multiply/2, divide/2]).

%%
%% starts the program 
%% 
%% main function that runs when the calculator program is booted up 
start() ->
    %% io:format prints text to the screen. '~n' means "start a new line"
    io:format("~n===================================~n"),
    io:format("    Basic Calculator     ~n"),
    io:format("===================================~n"),
    io:format("This calculator can add, subtract, multiply, and divide. Enter one of these (or quit): add, sub, mul, div, quit~n~n"),
    
    %% starts loop that'll ask for user input
    loop().


%% user loop, repeats so it'll ask the user what they want to calculate after each result is gvien so the whole calculator doesn't need to boot up each time

%% asks the user what they want to do, does it, and then runs itself again
loop() ->
    %% asks the user their desired operation 
    OpInput = io:get_line("Enter operation (add, sub, mul, div) or quit: "),
    
    %% cleans up user input for the code to read 
    Op = clean_input(OpInput),

    %% Check what the user typed and choose what to do next:
    case Op of
        %% text if the user decides to quit 
        "quit" -> 
            io:format("Thanks for using this calculator!~n"); 

        %% asks for the two numbers (also checks in operation input was valid)
        ValidOp when ValidOp =:= "add"; ValidOp =:= "sub"; ValidOp =:= "mul"; ValidOp =:= "div" ->
            N1 = get_number("Enter first number: "),
            N2 = get_number("Enter second number: "),
            
            %% executes the operation that was chosen 
            execute_operation(ValidOp, N1, N2),
            
            %% repeats the loop 
            loop(); 

        %% text for if an error in the input is caught 
        _ ->
            io:format("Invalid operation. Please try again.~n~n"),
            loop()
    end.


%% math router (deciding which math to do)

%% these functions look at the operation name and send the numbers to the right math tool
%% '~p' is a placeholder where the final answer will be printed.
execute_operation("add", A, B) -> io:format("Result: ~p~n~n", [add(A, B)]);
execute_operation("sub", A, B) -> io:format("Result: ~p~n~n", [subtract(A, B)]);
execute_operation("mul", A, B) -> io:format("Result: ~p~n~n", [multiply(A, B)]);
execute_operation("div", A, B) -> 
    %% special case for division because of the potential entering of '0'
    case divide(A, B) of
        %% prints error message if it doesn't work 
        {error, Reason} -> io:format("Error: ~p~n~n", [Reason]);
        %% prints result if it does work 
        Result          -> io:format("Result: ~p~n~n", [Result])
    end.


%% math calculations

%% math rules for add, subtract, and multiply
add(A, B)      -> A + B.
subtract(A, B) -> A - B.
multiply(A, B) -> A * B.

%% if the second number is exactly 0, immediately return an error 
%% _a means the first number doesn't get looked at 
divide(_A, 0)  -> {error, division_by_zero};
%% if the second number is anyhting by 0, the number is divided 
divide(A, B)   -> A / B.


%% cleans up the user's text entries for better usability 

%% removes extra spaces 
clean_input(Str) ->
    string:trim(Str, both, "\n ").

%% converts text to a number 
get_number(Prompt) ->
    Input = io:get_line(Prompt),
    Cleaned = clean_input(Input),
    
    %% attempts to have text become an integer 
    case string:to_integer(Cleaned) of
        {Int, []} -> Int; 
        
        %% attempts to have text become a float 
        _ ->
            case string:to_float(Cleaned) of
                {Float, []} -> Float; 
                
                %% defaults to zero if nothing else works 
                _ -> 
                    io:format("Invalid number! Defaulting to 0.~n"),
                    0
            end
    end.