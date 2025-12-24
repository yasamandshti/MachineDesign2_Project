clc ; clear ;
sf = 1.5 ;
ka = 0.86 ;
kd = 1.02 ;
ke = 0.814 ;
Sut = 650000000 ;
S_e = 325000000 ;
Se_b = ka*kd*ke*S_e ;

% inputs
d = 0.03 ;
kb = (1000*d/7.62)^(-0.107) ;
q = 0.68 ;
qs = 0.8 ;
 Kt = 2.8 ;
 Kts = 3.3 ;
Tm = 315.7 ;
x = 0.2915 ;
% end
if x>0 && x<0.15
    Mz = -823.6*x ;
elseif x>0.15 && x<0.3
    Mz = 157.9*(0.3-x)  ;
end
if x>0 && x<0.15
    My = -1525*x ;
elseif x>0.15 && x<0.3
    My = -1525*(0.3-x)  ;
end

Ma = sqrt((My^2)+(Mz^2)) ;
Ma = 0 ;
Se = Se_b*kb ;
 Kf = 1+(q*(Kt-1)) ;
 Kfs = 1+(qs*(Kts-1)) ;
% Kf = 2 ;
% Kfs = 1.6 ;
A = 2*Kf*Ma ;
B = sqrt(3)*Kfs*Tm ;

n = (3.14*(d^(3))/16)*(((A/Se)+(B/Sut))^(-1)) ;