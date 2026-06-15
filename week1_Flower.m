%% WEEK 1: PCA ON FLOWER VIDEO
clear; close all;

load('myvideo.mat');
demo_double = double(demo);
[rows, cols, frames] = size(demo_double);

X = reshape(demo_double, rows * cols, frames);
[coeff, score, latent, tsquared, explained] = pca(X');
explained = explained';

fprintf('PC1: %.1f%%, PC2: %.1f%%\n', explained(1), explained(2));

% Reconstruct using PC1+PC2
num_keep = 2;
X_recon = (score(:, 1:num_keep) * coeff(:, 1:num_keep)')' + mean(X, 2);
demo_recon = reshape(X_recon, rows, cols, frames);

% Save reconstructed video
save('reconstructed_video_PC1_PC2.mat', 'demo_recon');
fprintf('Saved: reconstructed_video_PC1_PC2.mat\n');


