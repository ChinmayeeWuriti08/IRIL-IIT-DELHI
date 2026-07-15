%% ======================================================================
%% WEEK 4: RISING EXPONENTIAL WAVEFORM
%% ======================================================================
%% PURPOSE:
%% Generate a rising exponential video: x*(1 - e^(-t/τ))
%% Understand exponential rise and its PCA behavior.
%%
%% LEARNINGS:
%% - Rising exponential starts at 0 and asymptotically approaches x
%% - τ (tau) controls the rise speed: larger τ = slower rise
%% - Uniform video = only 1 PC
%% ======================================================================

clear; close all;

rows = 100; cols = 100; frames = 100;
x = 200; tau = 20;

%% 1. CREATE RISING EXPONENTIAL
t = 1:frames;
waveform = x * (1 - exp(-t/tau));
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
plot(t, waveform, 'b-', 'LineWidth', 2);
xlabel('Frame'); ylabel('Brightness');
title(sprintf('Rising Exponential: x*(1 - e^{-t/%d})', tau));
grid on;

%% 4. PLAY VIDEO
for t = 1:frames
    imshow(video(:,:,t), [0,255]);
    title(sprintf('Rising Exp - Frame %d', t));
    drawnow;
    pause(0.05);
end

%% 5. SAVE
save('rising_exp_video.mat', 'video');
fprintf('===== WEEK 4 COMPLETE =====\n');
