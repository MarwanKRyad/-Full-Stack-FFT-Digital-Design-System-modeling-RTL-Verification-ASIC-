function [X] = core_algo(x,T,W0_8,W1_8,W2_8,W3_8)
X = complex(zeros(1,8));

EE=cast(butterfly2([x(1), x(5)],T),'like',T.b2_y);
EO=cast(butterfly2([x(3), x(7)],T),'like',T.b2_y);
OE=cast(butterfly2([x(2), x(6)],T),'like',T.b2_y);
OO=cast(butterfly2([x(4), x(8)],T),'like',T.b2_y);

E=cast(butterfly4([EE,EO],W0_8,W2_8,T),'like',T.b4_y);
O=cast(butterfly4([OE,OO],W0_8,W2_8,T),'like',T.b4_y);

X=cast(butterfly8([E,O],W0_8,W1_8, W2_8,W3_8,T),'like',T.X);
end