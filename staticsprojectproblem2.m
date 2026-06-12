%% Input variables
% put some code here to make the input prettier idk (pt 2)
P_inp = input("Force on lever (lb): ");                                 % lbs
L_inp = input("Length of top end of lever (in): ");                     % in
l_x_inp = input("Horizontal length of bottom end of lever (in): ");     % in
l_y_inp = input("Vertical length of bottom end of lever (in): ");       % in

% I hate that I've started naming varirables with _ instead of camel
% casing. I'm a disgrace to the C community </3

reactions = reaction(P_inp, L_inp, l_x_inp, l_y_inp);

disp(['Tension: ' num2str(reactions(1)) 'lbs, reaction @C: (' num2str(reactions(2)) ', ' num2str(reactions(3)) ');']);

%% Actual code
% yipee!!

function reaction = reaction(P, L, l_x, l_y)
    l = sqrt((l_x^2)+(l_y)^2);  % Calculate the lever arm of the tension
    T = (P*L)/l;                % Calculate the tension
    T_x = T * sqrt(2);
    T_y = T_x;
    F_rC_x = (-1 * (P - T_x));
    F_rC_y = (-1 * (-T_y));
    reaction = [T F_rC_y F_rC_x];
end

% Spread joy like confetti

%              .--~~,__
% :-....,-------`~~'._.'
%  `-,,,  ,_      ;'~U'
%   _,-' ,'`-__; '--.
%  (_/'~~      ''''(;
%
% "Woof woof!" -Gilbert Retrievington III