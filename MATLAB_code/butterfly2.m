function [b2_y] = butterfly2(b2_x,T)
b2_y = complex(zeros(1,2));
b2_y(1)=cast(b2_x(1) + b2_x(2),'like',T.b2_y);
b2_y(2)=cast(b2_x(1) - b2_x(2),'like',T.b2_y);

end

% inputs : Q5.7 
% outputs :Q6.6






