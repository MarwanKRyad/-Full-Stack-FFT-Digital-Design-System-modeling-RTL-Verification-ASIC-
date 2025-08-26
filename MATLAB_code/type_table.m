function [T] = type_table(typ)
switch typ
    case 'single'
        %2 butterfly's inputs, interals , outputs
        %FFT inputs
        T.x=single([]);                    
        %output
        T.b2_y=single([]);            

        %4 butterfly's inputs, interals , outputs
        %inputs
        T.b4_x=single([]);
        %internals
        T.mult4_1=single([]);
        T.mult4_2=single([]);
        %outputs
        T.b4_y=single([]);

        %8 butterfly's inputs, interals , outputs
        %inputs
        T.b8_x=single([]);
        %internals
        T.mult8_1=single([]);
        T.mult8_2=single([]);
        T.mult8_3=single([]);
        T.mult8_4=single([]);
        %FFT outputs
        T.X=single([]);

    case 'double'
        %2 butterfly's inputs, interals , outputs
        %FFT inputs
        T.x=double([]);                    
        %output
        T.b2_y=double([]);            

        %4 butterfly's inputs, interals , outputs
        %inputs
        T.b4_x=double([]);
        %internals
        T.mult4_1=double([]);
        T.mult4_2=double([]);
        %outputs
        T.b4_y=double([]);

        %8 butterfly's inputs, interals , outputs
        %inputs
        T.b8_x=double([]);
        %internals
        T.mult8_1=double([]);
        T.mult8_2=double([]);
        T.mult8_3=double([]);
        T.mult8_4=double([]);
        %FFT outputs
        T.X=double([]);

    case 'FxPt'
        %2 butterfly's inputs, interals , outputs
        %FFT inputs
        T.x=       fi([],1,5+7,7)                       % inputs    : Q5.7               
        %output 
        T.b2_y=    fi([],1,6+6,6)                       % outputs   : Q6.6         

        %4 butterfly's inputs, interals , outputs
        %inputs
        T.b4_x=    fi([],1,6+6,6)                       % inputs    : Q6.6 
        %internals 
        T.mult4_1= fi([],1,6+6,6)                       % internals : Q6.6
        T.mult4_2= fi([],1,6+6,6)                       % internals : Q6.6
        %outputs             
        T.b4_y=    fi([],1,7+5,5)                       % outputs   : Q7.5

        %8 butterfly's inputs, interals , outputs
        %inputs
        T.b8_x=   fi([],1,7+5,5)                        % inputs    : Q7.5
        %internals  
        T.mult8_1=fi([],1,7+5,5)                        % internals : Q7.5
        T.mult8_2=fi([],1,7+5,5)                        % internals : Q7.5
        T.mult8_3=fi([],1,7+5,5)                        % internals : Q7.5
        T.mult8_4=fi([],1,7+5,5)                        % internals : Q7.5
        %FFT outputs    
        T.X=      fi([],1,8+4,4)                        % outputs   : Q7.5


end
end










