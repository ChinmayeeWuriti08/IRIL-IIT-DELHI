%% ======================================================================
%% WEEK 2: UNIFORM SQUARE WAVE VIDEO
%% ======================================================================
%% PURPOSE:
%% Generate a synthetic video where every pixel follows the same square wave.
%% Understand that uniform video = only 1 principal component.
%%
%% LEARNINGS:
%% - Uniform video has 100% variance in PC1
%% - PC2 and PC3 are blank (zero variance)
%% - To get multiple PCs, we need variation between pixels
%% ======================================================================

clear; close all;

rows = 100; cols = 100; frames = 100;

%% 1. CREATE SQUARE WAVE
square_wave = [255 * ones(1, 50), zeros(1, 50)];  % 50 ON, 50 OFF

%% 2. CREATE UNIFORM VIDEO
video = zeros(rows, cols, frames);
for r = 1:rows
    for c = 1:cols
        video(r, c, :) = square_wave;
    end
end

%% 3. PLAY VIDEO
for t = 1:frames
    imshow(video(:,:,t), [0,255]);
    title(sprintf('Uniform Square Wave - Frame %d', t));
    drawnow;
    pause(0.05);
end

%% 4. PCA (SHOWS ONLY 1 COMPONENT)
X = reshape(double(video), rows*cols, frames);
[coeff, score, latent, tsquared, explained] = pca(X');
explained = explained';

fprintf('PC1 explains: %.2f%%\n', explained(1));
fprintf('PC2 explains: %.2f%%\n', explained(2));
fprintf('PC3 explains: %.2f%%\n', explained(3));

%% 5. SAVE
save('uniform_square_wave.mat', 'video');
fprintf('===== WEEK 2 COMPLETE =====\n');
