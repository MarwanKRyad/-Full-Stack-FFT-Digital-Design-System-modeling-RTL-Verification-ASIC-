package butterfly2_pkg;
task automatic butterfly2_task(
    input  signed [11:0] b2_x_R [0:1], // Real part of x
    input  signed [11:0] b2_x_j [0:1], // Imag part of x
    output signed [11:0] b2_y_R [0:1], // Real part of y
    output signed [11:0] b2_y_j [0:1]  // Imag part of y
);
    logic signed [12:0] temp_add_R, temp_add_j;
    logic signed [12:0] temp_sub_R, temp_sub_j;

    begin
        temp_add_R = {b2_x_R[0][11], b2_x_R[0]} + {b2_x_R[1][11], b2_x_R[1]};
        temp_add_j = {b2_x_j[0][11], b2_x_j[0]} + {b2_x_j[1][11], b2_x_j[1]};

        temp_sub_R = {b2_x_R[0][11], b2_x_R[0]} - {b2_x_R[1][11], b2_x_R[1]};
        temp_sub_j = {b2_x_j[0][11], b2_x_j[0]} - {b2_x_j[1][11], b2_x_j[1]};

        b2_y_R[0] = temp_add_R[12:1]; // ignore one bit fraction
        b2_y_j[0] = temp_add_j[12:1]; 
        b2_y_R[1] = temp_sub_R[12:1];
        b2_y_j[1] = temp_sub_j[12:1];
    end
endtask
endpackage 