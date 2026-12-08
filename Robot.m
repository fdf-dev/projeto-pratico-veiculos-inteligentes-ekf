classdef Robot < handle
    properties
        model          % 0 = cinemático, 1 = dinâmico
        dt             % passo de integração
        color
        % estado
        x = 0; y = 0; psi = 0;     % pose e orientação (yaw)
        beta = 0; dpsi = 0; v = 1; % deriva, taxa de yaw, velocidade
        % entradas
        deltaF = 0; FxR = 0;
        % constantes (von Hundelshausen et al., 2008, Seção 6.2)
        p = struct('m',2900, 'Jz',5561, 'caF',80000, 'caR',110000, ...
            'lF',1.425, 'lR',1.425, 'eCP',0);
    end
    methods
        function obj = Robot(type, model, dt, color)
            obj.model = model; obj.dt = dt; obj.color = color;
        end

        function DynamicModel(obj)
            p = obj.p; dt = obj.dt;
            b = obj.beta; dpsi = obj.dpsi; v = obj.v; dF = obj.deltaF;
            FxF = 0; FAx = 0; FAy = 0;  FxR = obj.FxR;

            % Forças laterais (Eqs. 35 e 36)
            FyR = p.caR*atan((p.lR*dpsi - v*sin(b))/(v*cos(b)));
            FyF = p.caF*(dF - atan((p.lF*dpsi + v*sin(b))/(v*cos(b))));

            A = FxR - FAx + FxF*cos(dF) - FyF*sin(dF);
            B = -FyR - FAy - FxF*sin(dF) - FyF*cos(dF);

            % Eq. 44: aceleração de yaw
            ddpsi = ((FyF*cos(dF) + FxF*sin(dF))*p.lF - FyR*p.lR + FAy*p.eCP)/p.Jz;
            % Eq. 43: taxa de deriva
            dbeta = -dpsi - (sin(b)*A + cos(b)*B)/(p.m*v);
            % Eq. 46: aceleração tangencial
            dv    = (cos(b)*A - sin(b)*B)/p.m;

            % Posição com os valores do passo k (Eqs. 50 e 51)
            obj.x = obj.x + v*cos(b + obj.psi)*dt;
            obj.y = obj.y + v*sin(b + obj.psi)*dt;
            obj.psi = obj.psi + dpsi*dt;

            % Euler explícito (integração do artigo)
            obj.dpsi = dpsi + ddpsi*dt;
            obj.beta = b + dbeta*dt;
            obj.v    = v + dv*dt;
        end
    end
end