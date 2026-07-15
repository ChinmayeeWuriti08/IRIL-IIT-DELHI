%% ======================================================================
%% WEEK 2: NOISY SQUARE WAVE - COMPLETE (Generation + PCA + Graphs)
%% ======================================================================
%% PURPOSE:
%% Generate a uniform square wave with added noise.
%% Apply PCA and verify that PC1 captures the signal and PC2/PC3 capture noise.
%%
%% LEARNINGS:
%% - PC1 = clean square wave (signal)
%% - PC2, PC3 = noise (residual)
%% - Noise with mean=0 keeps signal centered
%% - Clipping occurs when noise pushes values beyond 0-255
%% ======================================================================

clear; close all;

%% 1. GENERATE NOISY SQUARE WAVE VIDEO
fprintf('===== GENERATING NOISY SQUARE WAVE VIDEO =====\n');

rows = 100; cols = 100; frames = 100;

% Create uniform square wave (50 ON, 50 OFF)
square_wave = [255 * ones(1, 50), zeros(1, 50)];

% Create video (all pixels identical)
video = zeros(rows, cols, frames);
for r = 1:rows
    for c = 1:cols
        video(r, c, :) = square_wave;
    end
end

% Add noise: mean=0, amplitude=30 (visible fluctuations without clipping)
noise_mean = 0;
noise_amplitude = 30;

for r = 1:rows
    for c = 1:cols
        noise = (rand(1, frames) * 2 * noise_amplitude) - noise_amplitude;
        noise = noise + noise_mean;
        noisy_pixel = squeeze(video(r, c, :))' + noise;
        noisy_pixel = max(0, min(255, noisy_pixel));
        noisy_pixel = round(noisy_pixel);
        video(r, c, :) = noisy_pixel;
    end
end

%% 2. PLAY THE NOISY VIDEO
fprintf('Playing noisy square wave video...\n');
figure(1);
for t = 1:frames
    imshow(video(:,:,t), [0,255]);
    title(sprintf('Noisy Square Wave - Frame %d of %d', t, frames));
    drawnow;
    pause(0.05);
end

%% 3. APPLY PCA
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

%% 4. RECONSTRUCT PC1, PC2, PC3
fprintf('\n===== RECONSTRUCTING PCs =====\n');

% Reconstruct PC1
X_recon_PC1 = (score(:, 1) * coeff(:, 1)')' + mean(X, 2);
recon_PC1 = reshape(X_recon_PC1, rows, cols, frames);
recon_PC1_norm = (recon_PC1 - min(recon_PC1(:))) / (max(recon_PC1(:)) - min(recon_PC1(:))) * 255;

% Reconstruct PC2
if size(score, 2) >= 2
    X_recon_PC2 = (score(:, 2) * coeff(:, 2)')' + mean(X, 2);
    recon_PC2 = reshape(X_recon_PC2, rows, cols, frames);
    recon_PC2_norm = (recon_PC2 - min(recon_PC2(:))) / (max(recon_PC2(:)) - min(recon_PC2(:))) * 255;
else
    recon_PC2_norm = zeros(rows, cols, frames);
    fprintf('PC2 not available.\n');
end

% Reconstruct PC3
if size(score, 2) >= 3
    X_recon_PC3 = (score(:, 3) * coeff(:, 3)')' + mean(X, 2);
    recon_PC3 = reshape(X_recon_PC3, rows, cols, frames);
    recon_PC3_norm = (recon_PC3 - min(recon_PC3(:))) / (max(recon_PC3(:)) - min(recon_PC3(:))) * 255;
else
    recon_PC3_norm = zeros(rows, cols, frames);
    fprintf('PC3 not available.\n');
end

%% 5. PLAY RECONSTRUCTED VIDEOS
fprintf('\n===== PLAYING RECONSTRUCTED VIDEOS =====\n');

% PC1 Video
figure(2);
for t = 1:frames
    imshow(recon_PC1_norm(:,:,t), [0,255]);
    title(sprintf('PC1 RECONSTRUCTION (%.1f%%) - Frame %d', explained(1), t));
    drawnow;
    pause(0.05);
end

% PC2 Video (if available)
if size(score, 2) >= 2
    figure(3);
    for t = 1:frames
        imshow(recon_PC2_norm(:,:,t), [0,255]);
        title(sprintf('PC2 RECONSTRUCTION (%.1f%%) - Frame %d', explained(2), t));
        drawnow;
        pause(0.05);
    end
end

% PC3 Video (if available)
if size(score, 2) >= 3
    figure(4);
    for t = 1:frames
        imshow(recon_PC3_norm(:,:,t), [0,255]);
        title(sprintf('PC3 RECONSTRUCTION (%.1f%%) - Frame %d', explained(3), t));
        drawnow;
        pause(0.05);
    end
end

%% 6. PLOT 5 PIXEL GRAPHS FOR PC1, PC2, PC3
fprintf('\n===== PLOTTING PIXEL GRAPHS =====\n');

% Define 5 default pixels
pixels = [10,10; 25,50; 50,50; 75,80; 90,20];
pixel_names = {'(10,10)', '(25,50)', '(50,50)', '(75,80)', '(90,20)'};

% PC1 Pixel Graphs
figure(5);
set(gcf, 'Position', [100, 100, 1200, 800]);
for i = 1:5
    data = squeeze(recon_PC1_norm(pixels(i,1), pixels(i,2), :));
    subplot(2,3,i);
    plot(1:frames, data, 'r', 'LineWidth', 1.5);
    xlabel('Frame'); ylabel('Brightness');
    title(sprintf('PC1: Pixel %s', pixel_names{i}));
    grid on; ylim([-50, 300]);
end
sgtitle('PC1 RECONSTRUCTION - 5 Pixels (Clean Square Wave)');
saveas(gcf, 'outputs/Week2_PC1_Pixel_Graphs.png');

% PC2 Pixel Graphs (if available)
if size(score, 2) >= 2
    figure(6);
    set(gcf, 'Position', [100, 100, 1200, 800]);
    for i = 1:5
        data = squeeze(recon_PC2_norm(pixels(i,1), pixels(i,2), :));
        subplot(2,3,i);
        plot(1:frames, data, 'g', 'LineWidth', 1.5);
        xlabel('Frame'); ylabel('Brightness');
        title(sprintf('PC2: Pixel %s', pixel_names{i}));
        grid on;
    end
    sgtitle('PC2 RECONSTRUCTION - 5 Pixels (Noise Pattern)');
    saveas(gcf, 'outputs/Week2_PC2_Pixel_Graphs.png');
end

% PC3 Pixel Graphs (if available)
if size(score, 2) >= 3
    figure(7);
    set(gcf, 'Position', [100, 100, 1200, 800]);
    for i = 1:5
        data = squeeze(recon_PC3_norm(pixels(i,1), pixels(i,2), :));
        subplot(2,3,i);
        plot(1:frames, data, 'b', 'LineWidth', 1.5);
        xlabel('Frame'); ylabel('Brightness');
        title(sprintf('PC3: Pixel %s', pixel_names{i}));
        grid on;
    end
    sgtitle('PC3 RECONSTRUCTION - 5 Pixels (Residual Noise)');
    saveas(gcf, 'outputs/Week2_PC3_Pixel_Graphs.png');
end

%% 7. SAVE RESULTS
save('week2_noisy_square_wave_results.mat', 'video', 'recon_PC1_norm', ...
     'recon_PC2_norm', 'recon_PC3_norm', 'explained');
fprintf('\n===== WEEK 2 COMPLETE =====\n');
fprintf('Files saved:\n');
fprintf('  - week2_noisy_square_wave_results.mat\n');
fprintf('  - outputs/Week2_PC1_Pixel_Graphs.png\n');
fprintf('  - outputs/Week2_PC2_Pixel_Graphs.png (if PC2 exists)\n');
fprintf('  - outputs/Week2_PC3_Pixel_Graphs.png (if PC3 exists)\n');
