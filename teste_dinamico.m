clear; clc; close all;

dts = [0.001 0.01 0.1];     % passos de integração pedidos no exercício
T   = 10;                   % tempo total simulado [s]
cor = {'b','g','r'};

fig = figure('Position',[100 100 1100 700]);

for k = 1:numel(dts)
    dt = dts(k);
    robot = Robot(0, 1, dt, 'r');   % modelo dinâmico (2º argumento = 1)
    robot.v = 5;                    % velocidade inicial [m/s] (não use 0)

    N = round(T/dt);
    t = zeros(1,N);  X = zeros(6,N);   % x y psi beta dpsi v

    for i = 1:N
        ti = (i-1)*dt;
        robot.deltaF = 0.05*(ti >= 1 && ti < 4);  % esterça 0,05 rad entre 1 s e 4 s
        robot.FxR = 0;
        robot.DynamicModel();                     % avança um passo
        t(i) = ti;
        X(:,i) = [robot.x; robot.y; robot.psi; robot.beta; robot.dpsi; robot.v];
    end

    nome = sprintf('dt = %g s', dt);
    subplot(2,2,1); hold on; plot(X(1,:), X(2,:), cor{k}, 'DisplayName', nome);
    subplot(2,2,2); hold on; plot(t, X(6,:),       cor{k}, 'DisplayName', nome);
    subplot(2,2,3); hold on; plot(t, X(4,:),       cor{k}, 'DisplayName', nome);
    subplot(2,2,4); hold on; plot(t, X(5,:),       cor{k}, 'DisplayName', nome);
end

subplot(2,2,1); grid on; axis equal; xlabel('x [m]'); ylabel('y [m]'); title('Trajetória'); legend;
subplot(2,2,2); grid on; xlabel('t [s]'); ylabel('v [m/s]');      title('Velocidade'); legend;
subplot(2,2,3); grid on; xlabel('t [s]'); ylabel('\beta [rad]');  title('Ângulo de deriva'); legend;
subplot(2,2,4); grid on; xlabel('t [s]'); ylabel('d\psi/dt [rad/s]'); title('Taxa de yaw'); legend;

saveas(fig, 'resultados.png');   % imagem pronta para o relatório