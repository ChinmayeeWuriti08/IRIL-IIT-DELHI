%% ======================================================================
%% WEEK 3: BIPOLAR SAWTOOTH WITH NOISE
%% ======================================================================
%% PURPOSE:
%% Generate a bipolar sawtooth wave (-255 to +255) and add noise.
%% Understand clipping and why noise mean should be 0.
%%
%% LEARNINGS:
%% - Bipolar sawtooth: -255 → +255 → -255 → +255 (2 cycles)
%% - Noise with mean=0 keeps signal centered
%% - Noise with mean=250 causes clipping in ON cycle (values >255 become 255)
%% ======================================================================

clear; close all;

rows = 100; cols = 100; frames = 100;

%% 1. BIPOLAR SAWTOOTH (-255 TO +255)
bipolar_sawtooth = zeros(1, frames);
for i = 1:frames
    pos = mod(i-1, 50);
    if pos < 12.5
        bipolar_sawtooth(i) = -255 + (pos/12.5)*510;
    elseif pos < 25
        bipolar_sawtooth(i) = 255 - ((pos-12.5)/12.5)*510;
    elseif pos < 37.5
        bipolar_sawtooth(i) = -255 + ((pos-25)/12.5)*510;
    else
        bipolar_sawtooth(i) = 255 - ((pos-37.5)/12.5)*510;
    end
end

%% 2. CONVERT TO BRIGHTNESS (0-255)
brightness = (bipolar_sawtooth + 255) / 2;
brightness = round(brightness);

%% 3. CREATE VIDEO
video = zeros(rows, cols, frames);
for r = 1:rows
    for c = 1:cols
        video(r, c, :) = brightness;
    end
end

%% 4. ADD NOISE (MEAN=0, AMPLITUDE=30)
noise_mean = 0;
noise_amplitude = 30;
for r = 1:rows
    for c = 1:cols
        noise = (rand(1,frames)*2*noise_amplitude) - noise_amplitude + noise_mean;
        noisy = squeeze(video(r,c,:))' + noise;
        noisy = max(0, min(255, noisy));
        video(r,c,:) = round(noisy);
    end
end

%% 5. PLAY VIDEO
for t = 1:frames
    imshow(video(:,:,t), [0,255]);
    title(sprintf('Bipolar Sawtooth + Noise - Frame %d', t));
    drawnow;
    pause(0.05);
end

%% 6. SAVE
save('bipolar_sawtooth_video.mat', 'video');
fprintf('===== WEEK 3 COMPLETE =====\n');
