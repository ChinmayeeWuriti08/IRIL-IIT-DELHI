%% ======================================================================
%% WEEK 5: FOURIER SERIES SQUARE WAVE (10 Hz, 11th Harmonic)
%% ======================================================================
%% PURPOSE:
%% Build a square wave from odd harmonics using Fourier series.
%% Each harmonic separates into a different principal component.
%%
%% LEARNINGS:
%% - A square wave is built from odd harmonics: 1, 3, 5, 7, 9, 11...
%% - With random phases per pixel, PCA separates harmonics into PCs
%% - PC1 = 10 Hz (fundamental), PC2 = 30 Hz (3rd harmonic), etc.
%% - More harmonics = sharper square wave edges
%% ======================================================================

clear; close all;

rows = 100; cols = 100; frames = 200;
t = linspace(0, 2, frames);  % 2 seconds
f0 = 10;  % Fundamental frequency = 10 Hz

%% 1. CREATE VIDEO WITH RANDOM PHASES PER PIXEL
video = zeros(rows, cols, frames);

for r = 1:rows
    for c = 1:cols
        % Random phases for each harmonic (0 to 2π)
        p1 = rand*2*pi; p3 = rand*2*pi; p5 = rand*2*pi;
        p7 = rand*2*pi; p9 = rand*2*pi; p11 = rand*2*pi;

        % Build square wave from harmonics
        pixel_wave = sin(2*pi*f0*t + p1) + ...
                     (1/3)*sin(2*pi*3*f0*t + p3) + ...
                     (1/5)*sin(2*pi*5*f0*t + p5) + ...
                     (1/7)*sin(2*pi*7*f0*t + p7) + ...
                     (1/9)*sin(2*pi*9*f0*t + p9) + ...
                     (1/11)*sin(2*pi*11*f0*t + p11);

        % Scale by 4/pi and normalize to 0-255
        pixel_wave = (4/pi) * pixel_wave;
        pixel_wave_norm = (pixel_wave - min(pixel_wave)) / (max(pixel_wave) - min(pixel_wave));
        video(r, c, :) = round(pixel_wave_norm * 255);
    end
end

%% 2. PLAY VIDEO
for t_idx = 1:frames
    imshow(video(:,:,t_idx), [0,255]);
    title(sprintf('Fourier Square Wave (10 Hz) - Frame %d', t_idx));
    drawnow;
    pause(1/30);
end

%% 3. SAVE
save('fourier_10Hz_video.mat', 'video', 't', 'f0');
fprintf('===== WEEK 5 COMPLETE =====\n');
