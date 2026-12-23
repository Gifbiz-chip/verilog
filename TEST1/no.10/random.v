module random_number;
    integer num;
    integer i;
    initial
    begin
        for (i = 0; i < 10; i = i + 1)
        begin
            num = $urandom_range(200, 0) - 100;
            $display("Random number = %0d", num);
        end
    end
endmodule
