%%
% GetNewDataIndex
% Retorna o indice e o tipo do dado considerando GPS e CAN.
%
%   Entrada:
%       i_gps0 = indice anterior do dado GPS (deve ser inicializado com 0)
%       gps_data = estrutura com os dados GPS
%       i_can_v0 = indice anterior do dado CAN_speed (deve ser inicializado com 0)
%       can_speed_data = estrutura com os dados CAN_speed
%       i_can_phi0 = inidice anterior do dado CAN_Steering (deve ser inicializado com 0)
%       can_steering_data = estrutura com os dados CAN_Steering
%   Saida:
%       new_type = tipo do novo dado (0 = Nao tem dado novo; 1 = GPS; 2 = CAN_SPEED; 3 = CAN_STEERING)
%       i_gps = indice do dado GPS (Caso seja o dado novo, ele ja estara incrementado de 1)
%       i_can_v = indice do dado CAN_speed (Caso seja o dado novo, ele ja estara incrementado de 1)
%       i_can_phi= indice do dado CAN_Steering (Caso seja o dado novo, ele ja estara incrementado de 1)
%
%%
function [new_type, i_gps, i_can_v, i_can_phi] = GetNewDataIndex(i_gps0, gps_data, i_can_v0, can_speed_data, i_can_phi0, can_steering_data)

    new_type = 0;
    i_gps = i_gps0;
    i_can_v = i_can_v0;
    i_can_phi = i_can_phi0;
    
    %---------------- Pega o proximo indice possivel ----------------------
    if(i_gps0 <= gps_data.n_cols)
        i_gps_aux = i_gps0 + 1;
    end
    
    if(i_can_v0 <= can_speed_data.n_cols)
        i_can_v_aux = i_can_v0 + 1;
    end
    
    if(i_can_phi0 <= can_steering_data.n_cols)
        i_can_phi_aux = i_can_phi0 + 1;
    end
    %----------------------------------------------------------------------
    
    % Verifica se o dado novo e do GPS
    if(i_gps_aux <= gps_data.n_cols)
        if(i_can_v_aux <= can_speed_data.n_cols) % Verifica se não chegou ao fim do arquivo
            if( gps_data.t(i_gps_aux) < can_speed_data.t(i_can_v_aux) )
                if(i_can_phi_aux <= can_steering_data.n_cols) % Verifica se não chegou ao fim do arquivo
                    if( gps_data.t(i_gps_aux) < can_steering_data.t(i_can_phi_aux) )
                        new_type = 1;
                    end
                else
                    new_type = 1;
                end
            end
        else
             if(i_can_phi_aux <= can_steering_data.n_cols) % Verifica se não chegou ao fim do arquivo
                if( gps_data.t(i_gps_aux) < can_steering_data.t(i_can_phi_aux) )
                    new_type = 1;
                end
             else
                new_type = 1;   
             end
        end
    end

    % Verifica se o dado novo e do CAN_speed
    if(i_can_v_aux <= can_speed_data.n_cols)
        if(i_gps_aux <= gps_data.n_cols) % Verifica se não chegou ao fim do arquivo
            if( can_speed_data.t(i_can_v_aux) < gps_data.t(i_gps_aux) )
                if(i_can_phi_aux <= can_steering_data.n_cols) % Verifica se não chegou ao fim do arquivo
                    if( can_speed_data.t(i_can_v_aux) < can_steering_data.t(i_can_phi_aux) )
                        new_type = 2;
                    end
                else
                    new_type = 2;
                end
            end
        else
             if(i_can_phi_aux <= can_steering_data.n_cols) % Verifica se não chegou ao fim do arquivo
                if( can_speed_data.t(i_can_v_aux) < can_steering_data.t(i_can_phi_aux) )
                    new_type = 2;
                end
             else
                new_type = 2;   
             end
        end
    end
    
    % Verifica se o dado novo e do CAN_steering
    if(i_can_phi_aux <= can_steering_data.n_cols)
        if(i_can_v_aux <= can_speed_data.n_cols) % Verifica se não chegou ao fim do arquivo
            if( can_steering_data.t(i_can_phi_aux) < can_speed_data.t(i_can_v_aux) )
                if(i_gps_aux <= gps_data.n_cols) % Verifica se não chegou ao fim do arquivo
                    if( can_steering_data.t(i_can_phi_aux) < gps_data.t(i_gps_aux) )
                        new_type = 3;
                    end
                else
                    new_type = 3;
                end
            end
        else
             if(i_gps_aux <= gps_data.n_cols) % Verifica se não chegou ao fim do arquivo
                if( can_steering_data.t(i_can_phi_aux) < gps_data.t(i_gps_aux) )
                    new_type = 3;
                end
             else
                new_type = 3;   
             end
        end
    end
    
    % Copia o indice correto para a saida
    if(new_type == 1)
        i_gps = i_gps_aux;
        i_can_v = i_can_v0;
        i_can_phi = i_can_phi0;
    end
    if(new_type == 2)
        i_gps = i_gps0;
        i_can_v = i_can_v_aux;
        i_can_phi = i_can_phi0;
    end
    if(new_type == 3)
        i_gps = i_gps0;
        i_can_v = i_can_v0;
        i_can_phi = i_can_phi_aux;
    end
    
    if(new_type == 0)
        i_can_v = i_can_v0;
    end

    return;
end