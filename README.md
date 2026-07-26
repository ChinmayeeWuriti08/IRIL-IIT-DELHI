# IRIL @ IIT Delhi

> A living repository documenting my learning journey, assignments, experiments, and technical growth throughout the IRIL Program at IIT Delhi.


## About

This repository serves as my engineering notebook throughout the IRIL program.

Rather than simply storing assignment submissions, I use this repository to document concepts, implementations, experiments, notes, and reflections. The goal is to build a structured knowledge base that captures both *what I learned* and *how my understanding evolved* over time.

Whether you're a reviewer, collaborator, or future version of myself, this repository is intended to make the learning process easy to follow.

## How to Read This Repository

- **Prerequisites** → What you need to know before diving in.
- **Weekly Progress** → The main narrative of my journey.
- **Conclusions (so far)** → Reflections, results, limitations, and open questions.

## 🧠 Prerequisites (Background Knowledge)
---

## 📚 Weekly Progress (The Main Narrative)

> Each week is a chapter. Click to expand and explore.

---

<details>
<summary><strong>Week 1: Real Flower Video PCA</strong></summary>


**Problem Statement:**  
Apply PCA to a real infrared video (flower watering) to compress the data and identify the dominant pattern.

**My Work:**
- Loaded `myvideo.mat` (380 × 674 × 168 frames)
- Applied PCA → PC1 captured **97.9%** variance (water pouring event)
- Compressed **43,028,160** numbers → **220** numbers (195,582:1 ratio)
- Reconstructed video using PC1+PC2

**Code Files:**  
`Week1_Flower_PCA/week1_flower_pca.m`

**Diagrams / Visuals:**  
*(Placeholder for images: original frame, PC1 reconstruction, compression bar chart)*

**Conclusions (So Far):**  
- PCA is highly effective for video compression when the dominant pattern is strong.
- PC1 captured the water event; PC2 captured residual details.
- The compression ratio exceeded expectations — but reconstruction quality depends on the number of components retained.

</details>

---

<details>
<summary><strong>Week 2: Square Wave + Noise</strong> 📊</summary>

**Problem Statement:**  
Generate a uniform square wave, add random noise, and observe how PCA separates signal from noise.

**My Work:**
- Created a 100×100×100 video with 50 ON (255) and 50 OFF (0) frames.
- Added noise: mean=0, amplitude=30.
- Applied PCA → PC1 = clean square wave (signal), PC2/PC3 = noise (residual).

**Code Files:**  
`Week2_Square_Wave/week2_noisy_square_wave.m`

**Diagrams / Visuals:**  
*(Placeholder: noisy video frame, PC1 reconstruction, PC2 noise pattern)*

**Conclusions (So Far):**  
- Noise with mean=0 preserves the signal without clipping.
- PCA effectively separates structured signal (PC1) from unstructured noise (higher PCs).
- Attempt with mean=250, amplitude=200 failed due to clipping — learned about dynamic range.

</details>

---

<details>
<summary><strong>Week 3: Bipolar Sawtooth</strong></summary>

**Problem Statement:**  
Generate a bipolar sawtooth wave (-255 to +255) and experiment with noise addition.

**My Work:**
- Created 2-cycle bipolar sawtooth.
- Added noise with mean=0 (worked) and mean=250 (clipped).
- Learned that high mean noise saturates the ON cycle.

**Code Files:**  
`Week3_Sawtooth/bipolar_sawtooth.m`

**Diagrams / Visuals:**  
*(Placeholder: bipolar sawtooth graph, clipped vs non-clipped noise)*

**Conclusions (So Far):**  
- Clipping destroys information — brightness values >255 are lost.
- Noise parameters must respect the 0–255 dynamic range.

</details>

---

<details>
<summary><strong>Week 4: Exponential & AM Waveforms</strong></summary>

**Problem Statement:**  
Generate rising exponential, piecewise pulse, and amplitude-modulated (AM) signals to understand envelope-based waveforms.

**My Work:**
- Rising exponential: `x*(1 - e^(-t/τ))`
- Piecewise rising-decaying pulse: 0 → peak → 0
- AM signal: `envelope × carrier` (sine wave with growing amplitude)

**Code Files:**  
`Week4_Exponential_Waveforms/rising_exponential.m`  
`Week4_Exponential_Waveforms/piecewise_waveform.m`  
`Week4_Exponential_Waveforms/exponential_sine_AM.m`

**Diagrams / Visuals:**  
*(Placeholder: AM waveform with positive/negative envelopes)*

**Conclusions (So Far):**  
- Positive and negative envelopes define the bounds of oscillation.
- AM signals are useful for understanding modulated signals in communication systems.

</details>

---

<details>
<summary><strong>Week 5: Fourier 1Hz (3 Harmonics)</strong></summary>

**Problem Statement:**  
Build a square wave using 3 odd harmonics:  
`sin(ωt) + (1/3)sin(3ωt) + (1/5)sin(5ωt)`  
and verify that each harmonic separates into a different PC.

**My Work:**
- Generated video with random phases per pixel.
- Applied PCA → PC1 = 1Hz, PC2 = 3Hz, PC3 = 5Hz.

**Code Files:**  
`Week5_Fourier_1Hz/week5_fourier_1Hz.m`

**Diagrams / Visuals:**  
*(Placeholder: harmonic components, PC1-PC3 temporal profiles)*

**Conclusions (So Far):**  
- Random phases per pixel enable PCA to separate harmonics.
- Each harmonic is mathematically independent → PCA finds them as orthogonal components.

</details>

---

<details>
<summary><strong>Week 6: Fourier 10Hz (11 Harmonics)</strong> </summary>

**Problem Statement:**  
Build a square wave using 11 odd harmonics (up to 11th):  
`(4/π)[sin(10Hz) + (1/3)sin(30Hz) + ... + (1/11)sin(110Hz)]`

**My Work:**
- Generated 200-frame video (2 seconds).
- Random phases per pixel.
- Applied PCA → PC1=10Hz, PC2=30Hz, PC3=50Hz, PC4=70Hz, PC5=90Hz, PC6=110Hz.

**Code Files:**  
`Week6_Fourier_10Hz/fourier_10Hz.m`

**Diagrams / Visuals:**  
*(Placeholder: all 6 PC temporal profiles)*

**Conclusions (So Far):**  
- More harmonics = sharper square wave edges.
- Higher-order PCs capture finer details.
- PCA effectively decomposes signals into frequency components.

</details>

---

<details>
<summary><strong>Week 7: PCA on Fourier 10Hz</strong> </summary>

**Problem Statement:**  
Reconstruct PC1 through PC6 individually to understand what each component captures.

**My Work:**
- Reconstructed videos using only PC1, PC2, ..., PC6.
- Visualized temporal profiles for each.

**Code Files:**  
`Week7_PCA_Fourier/pca_fourier_10Hz.m`

**Diagrams / Visuals:**  
*(Placeholder: PC1-PC6 reconstruction frames)*

**Conclusions (So Far):**  
- PC1 is the fundamental sine wave.
- Higher PCs add edge sharpness.
- Without higher harmonics, the wave remains rounded.

</details>

---

<details>
<summary><strong>Week 8: Temporal Profiles</strong> </summary>

**Problem Statement:**  
Plot individual PC profiles and cumulative reconstructions to understand how each harmonic contributes to the final wave.

**My Work:**
- Plotted PC1, PC2, PC3 profiles for a single pixel.
- Plotted cumulative reconstructions: PC1, PC1+PC2, ..., PC1+...+PC6.

**Code Files:**  
`Week8_Temporal_Profiles/temporal_profiles.m`

**Diagrams / Visuals:**  
*(Placeholder: cumulative reconstruction overlay)*

**Conclusions (So Far):**  
- Adding harmonics progressively sharpens the waveform.
- PC1 alone is a sine wave; PC1+PC2+PC3 begins to resemble a square wave.

</details>

---

<details>
<summary><strong>Week 9: Three Reconstructed Movies</strong></summary>

**Problem Statement:**  
Compare reconstructions using different combinations of PCs.

**My Work:**
- Movie 1: PC1+PC2+PC3 (lower quality)
- Movie 2: PC1–PC5 (medium quality)
- Movie 3: All PCs (perfect reconstruction)

**Code Files:**  
`Week9_Reconstructed_Movies/three_movies.m`

**Diagrams / Visuals:**  
*(Placeholder: snapshot from each movie)*

**Conclusions (So Far):**  
- More PCs → higher quality but less compression.
- Trade-off between file size and fidelity.

</details>

---

<details>
<summary><strong>Week 10: All PCs & Combinations</strong></summary>

**Problem Statement:**  
Plot PC1, PC1+PC2, ..., PC1+...+PC11 to visualize the progressive reconstruction.

**My Work:**
- Created cumulative reconstructions.
- Plotted all combinations on one graph.

**Code Files:**  
`Week10_All_PCs/all_pcs_combinations.m`

**Diagrams / Visuals:**  
*(Placeholder: overlay of all cumulative reconstructions)*

**Conclusions (So Far):**  
- Each additional PC adds a layer of detail.
- The square wave reaches near-perfect shape with all 11 harmonics.

</details>

---



## 🧪 Experiments & Deep Dives (Rabbit Holes)

> Beyond the weekly tasks, I explored additional questions and tangents.

### What I Tried

- **Exponential Sine (AM Modulation)**  
  *Result:* Understood positive/negative envelopes.

- **Piecewise Rising-Decaying Waveform**  
  *Result:* Created a smooth pulse/flash effect.

- **Noisy Square Wave with Mean=250**  
  *Result:* Failed due to clipping; learned about dynamic range.

### Open Questions (Rabbit Holes)

- How does PCA behave with non-stationary signals?
- Can we use PCA for real-time video compression?
- What happens when we add more harmonics beyond the 11th?
- How does PCA compare to autoencoders for dimensionality reduction?

---

## 📊 Conclusions (So Far)

> These are my current reflections — not final answers, but stepping stones.

### Key Results

- PCA is highly effective for compression (195,582:1 ratio on flower video).
- With random phases, Fourier harmonics separate cleanly into different PCs.
- Noise with mean=0 preserves signal integrity better than shifted noise.

### Limitations

- PCA assumes linearity; it may not capture non-linear patterns.
- Uniform videos yield only 1 PC (limited insight).
- Reconstruction quality depends heavily on the number of components retained.
