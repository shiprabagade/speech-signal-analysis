% Loading the Speech Signal
[speech, Fs] = audioread('/MATLAB Drive/New Recording.wav');  
t = (0:length(speech)-1) / Fs;           % Time vector

% Plotting Original Speech Signal
figure;
subplot(2,1,1);
plot(t, speech);
title('Original Speech Signal');
xlabel('Time (s)');
ylabel('Amplitude');

% Frequency Analysis of Original Signal
speech_fft = fft(speech);
f = linspace(0, Fs, length(speech_fft));
subplot(2,1,2);
plot(f, abs(speech_fft));
title('Frequency Spectrum of Original Speech Signal');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
xlim([0, 5000]); % Limit for typical speech range

%% Step 1: Low-Pass Filter (Extract Low-Frequency Components)

%low-pass filter using Butterworth filter
fc_low = 300;  % Low-pass cutoff frequency (in Hz)
[b_low, a_low] = butter(4, fc_low / (Fs / 2), 'low');
low_freq_speech = filter(b_low, a_low, speech);

% Plotting Low-Frequency Component
figure;
subplot(2,1,1);
plot(t, low_freq_speech);
title('Low-Frequency Component of Speech Signal');
xlabel('Time (s)');
ylabel('Amplitude');

% Frequency Analysis of Low-Frequency Component
low_freq_fft = fft(low_freq_speech);
subplot(2,1,2);
plot(f, abs(low_freq_fft));
title('Frequency Spectrum of Low-Frequency Component');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
xlim([0, 5000]);

%% Step 2: High-Pass Filter (Extract High-Frequency Components)

% high-pass filter
fc_high = 300;  % High-pass cutoff frequency (in Hz)
[b_high, a_high] = butter(4, fc_high / (Fs / 2), 'high');
high_freq_speech = filter(b_high, a_high, speech);

% Plotting High-Frequency Component
figure;
subplot(2,1,1);
plot(t, high_freq_speech);
title('High-Frequency Component of Speech Signal');
xlabel('Time (s)');
ylabel('Amplitude');

% Frequency Analysis of High-Frequency Component
high_freq_fft = fft(high_freq_speech);
subplot(2,1,2);
plot(f, abs(high_freq_fft));
title('Frequency Spectrum of High-Frequency Component');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
xlim([0, 5000]);

%% Step 3: Spectrogram Analysis with Convolutional Filters

% Analyzing Spectrogram with emphasized low and high frequencies
figure;
subplot(2,1,1);
spectrogram(low_freq_speech, hamming(256), 200, 256, Fs, 'yaxis'); % Use hamming window
title('Spectrogram of Low-Frequency Component');

subplot(2,1,2);
spectrogram(high_freq_speech, hamming(256), 200, 256, Fs, 'yaxis'); % Use hamming window
title('Spectrogram of High-Frequency Component');

% Display spectrogram of original signal for comparison
figure;
spectrogram(speech, hamming(256), 200, 256, Fs, 'yaxis');
title('Spectrogram of Original Speech Signal');