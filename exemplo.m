clc;
clear;
close all;

load real_data.mat; %Carrega os dados no workspace

new_data_type = 4; % Condicao para entrar no while e fazer o primeiro loop 
                   %(0 = Nao tem dado novo; 1 = GPS; 2 = CAN_SPEED; 3 = CAN_STEERING)
i_gps = 0;
i_can_v = 0;
i_can_phi = 0;

% Converte Latitude e Longitude em X e Y pela transformação de Lambert93
[gps_x, gps_y] = lambert93_LatLon2XY( gps.lat, gps.lon);

t_1 = 0;    % tempo do dado no instante de tempo anterior.
t=0;        % tempo do dado atual 

% Enquanto tiver dado novo faça...
while ( new_data_type ~= 0 )
    % Recebe o novo indice e o tipo do dado
    [new_data_type, i_gps, i_can_v, i_can_phi] = GetNewDataIndex(i_gps, gps, i_can_v, can_fwheel_speed, i_can_phi, can_steering);
    
    %------------------- Tratamento do dado -------------------------------
    if(new_data_type == 1) % GPS
        
        % Implemente seu codigo para o dado GPS aqui!!!
         
        Y_gps = [gps_x(i_gps), gps_y(i_gps)];
        
        % Verifica se o tempo inicial foi definido
        if(t_1 == 0)
            t_1 = gps.t(i_gps);
            t = t_1;
        else
            t_1 = t;
            t = gps.t(i_gps);
        end
        
        
        
        %disp(['t = ', num2str(gps.t(i_gps)), 's novo dado GPS']);
    end
    if(new_data_type == 2) % CAN_speed

        % Implemente seu codigo para o dado CAN_speed aqui!!!
        
        Y_can_v = [can_fwheel_speed.v(i_can_v)];
        
        % Verifica se o tempo inicial foi definido
        if(t_1 == 0)
            t_1 = can_fwheel_speed.t(i_can_v);
            t = t_1;
        else
            t_1 = t;
            t = can_fwheel_speed.t(i_can_v);
        end
        
        

        %disp(['t = ', num2str(can_fwheel_speed.t(i_can_v)), 's novo dado Velocidade']);
    end
    
    if(new_data_type == 3) % CAN_steering

        % Implemente seu codigo para o dado CAN_steering aqui!!!
        
        Y_can_phi = [can_steering.phi(i_can_phi)];
        
        % Verifica se o tempo inicial foi definido
        if(t_1 == 0)
            t_1 = can_steering.t(i_can_phi);
            t = t_1;
        else
            t_1 = t;
            t = can_steering.t(i_can_phi);
        end
        
        

        %disp(['t = ', num2str(can_steering.t(i_can_phi)), 's novo dado Estercamento']);
    end
    %----------------------------------------------------------------------
    
    % Diferenca de tempo entre os dados
    dt = t - t_1;
end

figure(1)
hold on;
plot(gps_x, gps_y, '.');
hold off;
xlabel('m')
ylabel('m')

figure(2)
hold on;
plot(can_fwheel_speed.t, can_fwheel_speed.v, '.');
hold off;
xlabel('s')
ylabel('km/h')

figure(3)
hold on;
plot(can_steering.t, can_steering.phi, '.');
hold off;
xlabel('s')
ylabel('rad')

disp('Fim do programa');