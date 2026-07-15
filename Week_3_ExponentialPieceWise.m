%% ======================================================================
%% WEEK 4: PIECEWISE RISING-DECAYING WAVEFORM
%% ======================================================================
%% PURPOSE:
%% Generate a waveform that rises from 0 to peak and then decays back to 0.
%% This creates a "pulse" or "flash" effect.
%%
%% LEARNINGS:
%% - Piecewise functions combine different behaviors in different time regions
%% - Rising part: 0 → peak (exponential growth)
%% - Decaying part: peak → 0 (exponential decay)
%% ======================================================================

clear; close all;

rows = 100; cols = 100; frames = 100;
x = 200; tau = 20;

%% 1. CREATE PIECEWISE WAVEFORM
waveform = zeros(1, frames);
for t = 1:50
    waveform(t) = x * (1 - exp(-t/tau));      % Rising
end
for t = 51:100
    waveform(t) = x * exp(-(t-50)/tau);       % Decaying
end
waveform = round(waveform);

%% 2. CREATE VIDEO
video = zeros(rows, cols, frames);
for r = 1:rows
    for c = 1:cols
        video(r, c, :) = waveform;
    end
end

%% 3. PLOT WAVEFORM
figure;
plot(1:frames, waveform, 'r-', 'LineWidth', 2);
xlabel('Frame'); ylabel('Brightness');
title('Piecewise Rising-Decaying Waveform (Pulse)');
grid on;

%% 4. PLAY VIDEO
for t = 1:frames
    imshow(video(:,:,t), [0,255]);
    title(sprintf('Pulse Waveform - Frame %d', t));
    drawnow;
    pause(0.05);
end

%% 5. SAVE
save('piecewise_video.mat', 'video');
fprintf('===== WEEK 4 COMPLETE =====\n');
