%% ======================================================================
%% WEEK 6: PCA ON FOURIER 10Hz VIDEO
%% ======================================================================
%% PURPOSE:
%% Apply PCA to the Fourier square wave video.
%% Verify that each harmonic separates into a different PC.
%%
%% LEARNINGS:
%% - PC1 = 10 Hz (fundamental) ~70-80% variance
%% - PC2 = 30 Hz (3rd harmonic) ~15-25% variance
%% - PC3 = 50 Hz (5th harmonic) ~5-10% variance
%% - PC4 = 70 Hz, PC5 = 90 Hz, PC6 = 110 Hz (lower variance)
%% ======================================================================

clear; close all;

load('fourier_10Hz_video.mat');
video_double = double(video);
[rows, cols, frames] = size(video_double);

X = reshape(video_double, rows * cols, frames);
[coeff, score, latent, tsquared, explained] = pca(X');
explained = explained';

%% 1. DISPLAY PCA RESULTS
fprintf('===== PCA RESULTS =====\n');
for i = 1:min(6, length(explained))
    fprintf('PC%d explains: %.2f%% of variance\n', i, explained(i));
end

%% 2. RECONSTRUCT PC1 TO PC6
for k = 1:min(6, size(score, 2))
    X_recon = (score(:, k) * coeff(:, k)')' + mean(X, 2);
    recon = reshape(X_recon, rows, cols, frames);
    recon_norm = (recon - min(recon(:))) / (max(recon(:)) - min(recon(:))) * 255;
    eval(sprintf('recon_PC%d_norm = recon_norm;', k));
end

%% 3. SAVE RECONSTRUCTIONS
save('fourier_10Hz_pca.mat', 'recon_PC1_norm', 'recon_PC2_norm', 'recon_PC3_norm', ...
     'recon_PC4_norm', 'recon_PC5_norm', 'recon_PC6_norm', 'explained');
fprintf('===== WEEK 6 COMPLETE =====\n');
