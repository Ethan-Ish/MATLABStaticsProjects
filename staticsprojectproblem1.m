%% Input variables
% put some code here to make the input prettier idk
p = input("Precision (# of slices): ");  % no units
r = input("Radius (mm): ");        % mm

center = rSum(p, r);

disp(['Centroid: (' num2str(center(1)) ', ' num2str(center(2)) ')']);

%% Actual code
% yay!!

function rSum = rSum(precision, radius)
    %% Data variables
    % stuff to remember
    width = radius / precision;
    fullArea = 0;
    xWeight = 0;
    yWeight = 0;
    
    %% Get height
    % note I solved for this ahead of time
    % this returns 0 < y < bottom corner of a circle
    % with the specified radius
    % I'm calling it this because it's so much fun
    fun = @(x) ( radius - ( sqrt( (radius^2) - ( (x-radius)^2 ) ) ) );
    
    for x = 0:width:radius % increment by width of each reimann slice
                           % (this'll be left hand)
        area = width * fun(x);
        fullArea = fullArea + area;
        xWeight = xWeight + (x + (width / 2)) * area;
        yWeight = yWeight + (fun(x) / 2) * area; %im sure this is efficient
    end

    xCent = xWeight / fullArea;
    yCent = yWeight / fullArea;

    rSum = [xCent yCent];
end

% Spread joy like confetti

%                                         .o.
%                                       o8888o
%                                      d888888b
%                                      `Y8888P'
%                                  o .oood88booo. .o
%                            Ybo  .88888888888888888.
%                            "8888888888888888888888888b,
%                           .o88888888888888888888888888"
%                         Y88888888888888888888888888888b.
%                        .o8888888888888888888888888888888.
%                        8888888888888888888888888888888888
%         o, ,db, ,o    d8888888888888888888888888888888888[
%        .8888888888.   88888888888888888888888888888888888[
%       o888888888888b ]88888888888888888888888888888888888
%      d88888888888888o88888888888888888888888888888888888P
%  .o8o88888888888888888888888888888888888888888888888888"
% <8888888888888888888888888888888888888888888888888888K
%   "Y"88888888888888888888888888888888888888888888888888o
%      Y88888888888888"88888888888888888888888888888888888b
%       "888888888888" ]88888888888888888888888888888888888
%        '8888888888`   88888888888888888888888888888888888[
%         "` "YP" `"    "8888888888888888888888888888888888[
%                         888888888888888888888888888888888
%                         "8888888888888888888888888888888'
%                         d88888888888888888888888888888P'
%                           `"88888888888888888888888888o
%                            ,8888888888888888888888888P'
%                            dP"  "88888888888888888
%                                  " `"""Y88P"""' "'
%                                      .d8888b.
%                                      Y888888P      -MJR
%                                       "8888"       yeah, ill give him
%                                         `"'       credit
