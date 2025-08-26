function [b4_y] = butterfly4(b4_x, W_down1,W_down2,T)

%{
          ___________
  x(1)-> |           | ->y(1)
  x(2)-> |           | ->y(2)
  x(3)-> |           | ->y(3) (W_down1)
  x(4)-> |___________| ->y(4) (W_down2)
%}

mult4_1=cast(W_down1*b4_x(3),'like',T.mult4_1);
mult4_2=cast(W_down2*b4_x(4),'like',T.mult4_2);

b4_y =complex(zeros(1,4));
b4_y(1)=cast(b4_x(1) + mult4_1,'like',T.b4_y);
b4_y(2)=cast(b4_x(2) + mult4_2,'like',T.b4_y);

b4_y(3)=cast(b4_x(1) - mult4_1,'like',T.b4_y);
b4_y(4)=cast(b4_x(2) - mult4_2,'like',T.b4_y);
end

% inputs   : Q6.6 
% internals: Q6.6
% outputs  : Q7.5


