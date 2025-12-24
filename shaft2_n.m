clc ; clear ;
sf = 1.5 ;
ka = 0.86 ;
kd = 1.02 ;
ke = 0.814 ;
Sut = 650000000 ;
S_e = 325000000 ;
Se_b = ka*kd*ke*S_e ;

% inputs
d = 0.035 ;
kb = (1000*d/7.62)^(-0.107) ;
q = 0.68 ;
qs = 0.9 ;
 Kt = 1.55 ;
 Kts = 1.33 ;
Tm = 0 ;
x = 0.0125 ;
% end
if x>0 && x<0.15
    Mz = -975.2*x ;
elseif x>0.15 && x<0.55
    Mz = -87.07*x + 202.4325 ;
elseif x>0.55 && x<0.7
    Mz = -743.6*x + 520.52 ;
end
if x>0 && x<0.15
    My = 1852*x ;
elseif x>0.15 && x<0.55
    My = -715*x + 385.05 ;
elseif x>0.55 && x<0.7
    My = -55*x +38.25 ;
end

Ma = sqrt((My^2)+(Mz^2)) ;
Se = Se_b*kb ;
Kf = 1+(q*(Kt-1)) ;
Kfs = 1+(qs*(Kts-1)); 
% Kf = 2 ;
% Kfs = 1.6 ;
A = 2*Kf*Ma ;
B = sqrt(3)*Kfs*Tm ;

n = (3.14*(d^(3))/16)*(((A/Se)+(B/Sut))^(-1)) ;