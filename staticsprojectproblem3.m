%% Input variables
% put some code here to make the input prettier idk (pt 2)
F_app = input("Force applied (lb): ");                  % lb
%rad = input("Radius of curve (in): ");  in my estimtion this isn't necessary, am I crazy??????    % in
BC_inp = input("Length of left arm of seesaw (in): ");          % in
CD_inp = input("Length of right arm of seesaw (in): ");         % in

reactionForce = reaction(F_app, BC_inp, CD_inp);
xA = reactionForce(1);
yA = reactionForce(2);
xC = reactionForce(3);
yC = reactionForce(4);

disp(['Reactions @A: (' num2str(xA) ', ' num2str(yA) ') lbs ; @C: (' num2str(xC) ', ' num2str(yC) ') lbs ;']);

%% Actual code
% yipee!!
function reaction = reaction(F_applied, BC, CD)
    F_rA_x = -1 * (F_applied * CD) / (BC);
    F_rA_y = (F_applied * CD) / (BC);
    % this line made me realize
    % why you can't write x * y as
    % xy (cause then BC = B * C)
    F_rC_x = F_rA_x;
    F_rC_y = (F_rA_y) + F_applied;
    reaction = [F_rC_x F_rC_y F_rA_x F_rA_y];
end

% Spread joy like confetti

%  ,.
%  \-'__
% / o.__o____ 
% \/_/ /.___/--,
%   ||\'
%   | /
%   \_\
%   -'' mrf
%
% Chuck Norris