function [X] = butterfly8(b8_x, W_down1,W_down2, W_down3,W_down4,T)

%{
           ___________
  x(1) -> |           | ->X(1)
  x(2) -> |           | ->X(2)
  x(3) -> |           | ->X(3)
  x(4) -> |           | ->X(4)
  x(5) -> |           | ->X(5) (W_down1)
  x(6) -> |           | ->X(6) (W_down2)
  x(7) -> |           | ->X(7) (W_down3)
  x(8) -> |___________| ->X(8) (W_down4)
%}

mult8_1=cast(W_down1*b8_x(5),'like',T.mult8_1);
mult8_2=cast(W_down2*b8_x(6),'like',T.mult8_2)


mult8_3=cast(W_down3*b8_x(7),'like',T.mult8_3);
mult8_4=cast(W_down4*b8_x(8),'like',T.mult8_4);

X =complex(zeros(1,8));
X(1)= cast(b8_x(1) + mult8_1,'like',T.X);
X(2)= cast(b8_x(2) + mult8_2,'like',T.X);
X(3)= cast(b8_x(3) + mult8_3,'like',T.X);
X(4)= cast(b8_x(4) + mult8_4,'like',T.X);
X(5)= cast(b8_x(1) - mult8_1,'like',T.X);
X(6)= cast(b8_x(2) - mult8_2,'like',T.X);
X(7)= cast(b8_x(3) - mult8_3,'like',T.X);
X(8)= cast(b8_x(4) - mult8_4,'like',T.X);
end

% inputs   : Q7.5
% internals: Q7.5
% outputs  : Q8.4


