function [PWM2, PWM1] = fcn(time, frequency, phase)

    Tswitching = 1 / frequency;
    
    PWM1 = 0;
    PWM2 = 0;

    y1 = mod(time, Tswitching);
    if y1 < Tswitching/2
        PWM1 = 1;
    end

    tphi = Tswitching * phase / 360;
    y2 = mod(time + tphi, Tswitching);

    if y2 < Tswitching/2
        PWM2 = 1;
    end

end