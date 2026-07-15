%% ======================================================================
%% WEEK 5: FOURIER 1Hz SQUARE WAVE - COMPLETE (Generation + PCA + Graphs)
%% ======================================================================
%% PURPOSE:
%% Generate a square wave from 3 odd harmonics:
%% sin(ωt) + (1/3)sin(3ωt) + (1/5)sin(5ωt)
%%
%% LEARNINGS:
%% - Each harmonic separates into a different PC with random phases
%% - PC1 = Fundamental (1 Hz)
%% - PC2 = 3rd harmonic (3 Hz)
%% - PC3 = 5th harmonic (5 Hz)
%% ======================================================================

clear; close all;

%% 0. LOAD STATISTICS PACKAGE (REQUIRED FOR PCA)
pkg load statistics;

%% 1. CREATE OUTPUTS FOLDER IF NOT EXISTS
if ~exist('outputs', 'dir')
    mkdir('outputs');
    fprintf('Created outputs folder.\n');
end

%% 2. GENERATE FOURIER 1Hz VIDEO
fprintf('===== GENERATING FOURIER 1Hz VIDEO =====\n');

rows = 100; cols = 100; frames = 100;
t = linspace(0, 1, frames);
f = 1;  % Fundamental frequency = 1 Hz

% Create video with random phases per pixel
video = zeros(rows, cols, frames);

for r = 1:rows
    for c = 1:cols
        % Random phases for each harmonic (0 to 2π)
        phase1 = rand * 2 * pi;
        phase3 = rand * 2 * pi;
        phase5 = rand * 2 * pi;

        % Generate pixel waveform with random phases
        pixel_wave = sin(2 * pi * f * t + phase1) + ...
                     (1/3) * sin(2 * pi * 3 * f * t + phase3) + ...
                     (1/5) * sin(2 * pi * 5 * f * t + phase5);

        % Normalize to 0-255
        pixel_wave_norm = (pixel_wave - min(pixel_wave)) / (max(pixel_wave) - min(pixel_wave));
        pixel_wave_video = round(pixel_wave_norm * 255);

        video(r, c, :) = pixel_wave_video;
    end
end

%% 3. PLAY THE VIDEO
fprintf('Playing Fourier 1Hz video...\n');
figure(1);
for t_idx = 1:frames
    imshow(video(:,:,t_idx), [0,255]);
    title(sprintf('Fourier 1Hz Square Wave - Frame %d of %d', t_idx, frames));
    drawnow;
    pause(0.05);
end

%% 4. PLOT THE THREE HARMONICS
figure(2);
fundamental = sin(2 * pi * f * t);
harm3 = (1/3) * sin(2 * pi * 3 * f * t);
harm5 = (1/5) * sin(2 * pi * 5 * f * t);
square_wave_raw = fundamental + harm3 + harm5;
square_wave_norm = (square_wave_raw - min(square_wave_raw)) / (max(square_wave_raw) - min(square_wave_raw));
square_wave_video = round(square_wave_norm * 255);

subplot(4,1,1);
plot(t, fundamental, 'r-', 'LineWidth', 1.5);
title('Fundamental: sin(2π·1·t)'); ylabel('Amplitude'); grid on;

subplot(4,1,2);
plot(t, harm3, 'g-', 'LineWidth', 1.5);
title('3rd Harmonic: (1/3)·sin(2π·3·t)'); ylabel('Amplitude'); grid on;

subplot(4,1,3);
plot(t, harm5, 'b-', 'LineWidth', 1.5);
title('5th Harmonic: (1/5)·sin(2π·5·t)'); ylabel('Amplitude'); grid on;

subplot(4,1,4);
plot(t, square_wave_video, 'k-', 'LineWidth', 1.5);
title('Sum: Square Wave (Normalized to 0-255)');
xlabel('Time (s)'); ylabel('Brightness');
grid on; ylim([-10, 265]);

%% 5. APPLY PCA
fprintf('\n===== APPLYING PCA =====\n');
video_double = double(video);
[rows, cols, frames] = size(video_double);

X = reshape(video_double, rows * cols, frames);
[coeff, score, latent, tsquared, explained] = pca(X');
explained = explained';

fprintf('PC1 explains: %.2f%% of variance\n', explained(1));
if length(explained) >= 2
    fprintf('PC2 explains: %.2f%% of variance\n', explained(2));
end
if length(explained) >= 3
    fprintf('PC3 explains: %.2f%% of variance\n', explained(3));
end

%% 6. RECONSTRUCT PC1, PC2, PC3
fprintf('\n===== RECONSTRUCTING PCs =====\n');

% PC1
X_recon_PC1 = (score(:, 1) * coeff(:, 1)')' + mean(X, 2);
recon_PC1 = reshape(X_recon_PC1, rows, cols, frames);
recon_PC1_norm = (recon_PC1 - min(recon_PC1(:))) / (max(recon_PC1(:)) - min(recon_PC1(:))) * 255;

% PC2
if size(score, 2) >= 2
    X_recon_PC2 = (score(:, 2) * coeff(:, 2)')' + mean(X, 2);
    recon_PC2 = reshape(X_recon_PC2, rows, cols, frames);
    recon_PC2_norm = (recon_PC2 - min(recon_PC2(:))) / (max(recon_PC2(:)) - min(recon_PC2(:))) * 255;
else
    recon_PC2_norm = zeros(rows, cols, frames);
    fprintf('PC2 not available.\n');
end

% PC3
if size(score, 2) >= 3
    X_recon_PC3 = (score(:, 3) * coeff(:, 3)')' + mean(X, 2);
    recon_PC3 = reshape(X_recon_PC3, rows, cols, frames);
    recon_PC3_norm = (recon_PC3 - min(recon_PC3(:))) / (max(recon_PC3(:)) - min(recon_PC3(:))) * 255;
else
    recon_PC3_norm = zeros(rows, cols, frames);
    fprintf('PC3 not available.\n');
end

%% 7. PLAY RECONSTRUCTED VIDEOS
fprintf('\n===== PLAYING RECONSTRUCTED VIDEOS =====\n');

% PC1 Video
figure(3);
for t_idx = 1:frames
    imshow(recon_PC1_norm(:,:,t_idx), [0,255]);
    title(sprintf('PC1: Fundamental (1 Hz) - Frame %d (%.1f%%)', t_idx, explained(1)));
    drawnow;
    pause(0.05);
end

% PC2 Video
if size(score, 2) >= 2
    figure(4);
    for t_idx = 1:frames
        imshow(recon_PC2_norm(:,:,t_idx), [0,255]);
        title(sprintf('PC2: 3rd Harmonic (3 Hz) - Frame %d (%.1f%%)', t_idx, explained(2)));
        drawnow;
        pause(0.05);
    end
end

% PC3 Video
if size(score, 2) >= 3
    figure(5);
    for t_idx = 1:frames
        imshow(recon_PC3_norm(:,:,t_idx), [0,255]);
        title(sprintf('PC3: 5th Harmonic (5 Hz) - Frame %d (%.1f%%)', t_idx, explained(3)));
        drawnow;
        pause(0.05);
    end
end

%% 8. PLOT TEMPORAL PROFILES FOR A SAMPLE PIXEL
fprintf('\n===== PLOTTING TEMPORAL PROFILES =====\n');

sample_row = 50; sample_col = 50;
pixel_PC1 = squeeze(recon_PC1_norm(sample_row, sample_col, :));
pixel_PC2 = squeeze(recon_PC2_norm(sample_row, sample_col, :));
pixel_PC3 = squeeze(recon_PC3_norm(sample_row, sample_col, :));
pixel_original = squeeze(double(video(sample_row, sample_col, :)));
original_norm = (pixel_original - min(pixel_original)) / (max(pixel_original) - min(pixel_original)) * 255;

figure(6);
set(gcf, 'Position', [100, 100, 1200, 800]);

subplot(2,2,1);
plot(t, original_norm, 'k-', 'LineWidth', 1.5);
title('Original Fourier Square Wave'); xlabel('Time (s)'); ylabel('Brightness'); grid on;

subplot(2,2,2);
plot(t, pixel_PC1, 'r-', 'LineWidth', 1.5);
title(sprintf('PC1: Fundamental (1 Hz) (%.1f%%)', explained(1)));
xlabel('Time (s)'); ylabel('Brightness'); grid on;

subplot(2,2,3);
plot(t, pixel_PC2, 'g-', 'LineWidth', 1.5);
title(sprintf('PC2: 3rd Harmonic (3 Hz) (%.1f%%)', explained(2)));
xlabel('Time (s)'); ylabel('Brightness'); grid on;

subplot(2,2,4);
plot(t, pixel_PC3, 'b-', 'LineWidth', 1.5);
title(sprintf('PC3: 5th Harmonic (5 Hz) (%.1f%%)', explained(3)));
xlabel('Time (s)'); ylabel('Brightness'); grid on;

% Use title instead of sgtitle
subplot(2,2,2);
title('Temporal Profiles - Fourier 1Hz (Pixel (50,50))');
saveas(gcf, 'outputs/Week5_Fourier1Hz_Profiles.png');

%% 9. PLOT 5 PIXEL GRAPHS FOR PC1, PC2, PC3
fprintf('\n===== PLOTTING 5 PIXEL GRAPHS =====\n');

pixels = [10,10; 25,50; 50,50; 75,80; 90,20];
pixel_names = {'(10,10)', '(25,50)', '(50,50)', '(75,80)', '(90,20)'};

% PC1
figure(7);
set(gcf, 'Position', [100, 100, 1200, 800]);
for i = 1:5
    data = squeeze(recon_PC1_norm(pixels(i,1), pixels(i,2), :));
    subplot(2,3,i);
    plot(t, data, 'r', 'LineWidth', 1.5);
    xlabel('Time (s)'); ylabel('Brightness');
    title(sprintf('PC1: Pixel %s', pixel_names{i}));
    grid on; ylim([-50, 300]);
end
subplot(2,3,6);
title('PC1 RECONSTRUCTION - 5 Pixels (Fundamental 1 Hz)');
saveas(gcf, 'outputs/Week5_PC1_Pixel_Graphs.png');

% PC2
if size(score, 2) >= 2
    figure(8);
    set(gcf, 'Position', [100, 100, 1200, 800]);
    for i = 1:5
        data = squeeze(recon_PC2_norm(pixels(i,1), pixels(i,2), :));
        subplot(2,3,i);
        plot(t, data, 'g', 'LineWidth', 1.5);
        xlabel('Time (s)'); ylabel('Brightness');
        title(sprintf('PC2: Pixel %s', pixel_names{i}));
        grid on;
    end
    subplot(2,3,6);
    title('PC2 RECONSTRUCTION - 5 Pixels (3rd Harmonic 3 Hz)');
    saveas(gcf, 'outputs/Week5_PC2_Pixel_Graphs.png');
end

% PC3
if size(score, 2) >= 3
    figure(9);
    set(gcf, 'Position', [100, 100, 1200, 800]);
    for i = 1:5
        data = squeeze(recon_PC3_norm(pixels(i,1), pixels(i,2), :));
        subplot(2,3,i);
        plot(t, data, 'b', 'LineWidth', 1.5);
        xlabel('Time (s)'); ylabel('Brightness');
        title(sprintf('PC3: Pixel %s', pixel_names{i}));
        grid on;
    end
    subplot(2,3,6);
    title('PC3 RECONSTRUCTION - 5 Pixels (5th Harmonic 5 Hz)');
    saveas(gcf, 'outputs/Week5_PC3_Pixel_Graphs.png');
end

%% 10. SAVE RESULTS
save('week5_fourier_1Hz_results.mat', 'video', 'recon_PC1_norm', ...
     'recon_PC2_norm', 'recon_PC3_norm', 'explained');
fprintf('\n===== WEEK 5 COMPLETE =====\n');
fprintf('Files saved:\n');
fprintf('  - week5_fourier_1Hz_results.mat\n');
fprintf('  - outputs/Week5_Fourier1Hz_Profiles.png\n');
fprintf('  - outputs/Week5_PC1_Pixel_Graphs.png\n');
fprintf('  - outputs/Week5_PC2_Pixel_Graphs.png (if PC2 exists)\n');
fprintf('  - outputs/Week5_PC3_Pixel_Graphs.png (if PC3 exists)\n');
