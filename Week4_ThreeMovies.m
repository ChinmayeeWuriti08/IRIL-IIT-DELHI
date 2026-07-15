%% ======================================================================
%% WEEK 7: THREE RECONSTRUCTED MOVIES
%% ======================================================================
%% PURPOSE:
%% Create 3 movies from different combinations of PCs.
%% Compare reconstruction quality with different numbers of components.
%%
%% LEARNINGS:
%% - Movie 1 (PC1+PC2+PC3): Lower quality, smooth edges
%% - Movie 2 (PC1-PC5): Medium quality
%% - Movie 3 (All PCs 1-11): Perfect reconstruction
%% - More PCs = sharper square wave edges
%% ======================================================================

clear; close all;

load('fourier_10Hz_video.mat');
video_double = double(video);
[rows, cols, frames] = size(video_double);

X = reshape(video_double, rows * cols, frames);
[coeff, score, latent, tsquared, explained] = pca(X');

%% 1. RECONSTRUCT MOVIE 1: PC1+PC2+PC3
X_recon_123 = (score(:, 1:3) * coeff(:, 1:3)')' + mean(X, 2);
recon_123 = reshape(X_recon_123, rows, cols, frames);
recon_123_norm = (recon_123 - min(recon_123(:))) / (max(recon_123(:)) - min(recon_123(:))) * 255;

%% 2. RECONSTRUCT MOVIE 2: PC1-PC5
X_recon_5 = (score(:, 1:5) * coeff(:, 1:5)')' + mean(X, 2);
recon_5 = reshape(X_recon_5, rows, cols, frames);
recon_5_norm = (recon_5 - min(recon_5(:))) / (max(recon_5(:)) - min(recon_5(:))) * 255;

%% 3. RECONSTRUCT MOVIE 3: ALL PCS (1-11)
X_recon_all = (score(:, 1:end) * coeff(:, 1:end)')' + mean(X, 2);
recon_all = reshape(X_recon_all, rows, cols, frames);
recon_all_norm = (recon_all - min(recon_all(:))) / (max(recon_all(:)) - min(recon_all(:))) * 255;

%% 4. SAVE ALL MOVIES
save('reconstructed_movies.mat', 'recon_123_norm', 'recon_5_norm', 'recon_all_norm');
fprintf('===== WEEK 7 COMPLETE =====\n');
