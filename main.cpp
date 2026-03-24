#include <iostream>
#include <cmath>
#include <cstdlib>
#include <ctime>
#include "practice3_2.h"

const double PI = 3.14159265358979323846;
const double CARRIER_FREQ = 100.0; // 载波频率
const double SAMPLING_FREQ = 1000.0; // 采样频率

int generate_cover_signal(double *cover, const int size) {
    if (cover == nullptr || size <= 0) {
        return -1;
    }
    
    for (int i = 0; i < size; i++) {
        double t = i / SAMPLING_FREQ;
        cover[i] = sin(2 * PI * CARRIER_FREQ * t);
    }
    
    return 0;
}

int simulate_digital_modulation_signal(unsigned char *message, const int size) {
    if (message == nullptr || size <= 0) {
        return -1;
    }
    
    srand(time(nullptr));
    for (int i = 0; i < size; i++) {
        message[i] = rand() % 2;
    }
    
    return 0;
}

int simulate_analog_modulation_signal(double *message, const int size) {
    if (message == nullptr || size <= 0) {
        return -1;
    }
    
    double msg_freq = 5.0; // 模拟信号频率
    for (int i = 0; i < size; i++) {
        double t = i / SAMPLING_FREQ;
        message[i] = 0.5 * sin(2 * PI * msg_freq * t);
    }
    
    return 0;
}

int modulate_digital_frequency(double *cover, const int cover_len, const unsigned char *message, const int msg_len) {
    if (cover == nullptr || message == nullptr || cover_len <= 0 || msg_len <= 0) {
        return -1;
    }
    
    int samples_per_bit = cover_len / msg_len;
    double freq_dev = 20.0; // 频率偏移
    
    for (int i = 0; i < msg_len; i++) {
        double freq = CARRIER_FREQ + (message[i] ? freq_dev : -freq_dev);
        for (int j = 0; j < samples_per_bit && i * samples_per_bit + j < cover_len; j++) {
            double t = (i * samples_per_bit + j) / SAMPLING_FREQ;
            cover[i * samples_per_bit + j] = sin(2 * PI * freq * t);
        }
    }
    
    return 0;
}

int modulate_analog_frequency(double *cover, const int cover_len, const double *message, const int msg_len) {
    if (cover == nullptr || message == nullptr || cover_len <= 0 || msg_len <= 0) {
        return -1;
    }
    
    double freq_dev = 20.0; // 频率偏移
    for (int i = 0; i < cover_len; i++) {
        int msg_index = i * msg_len / cover_len;
        double freq = CARRIER_FREQ + message[msg_index] * freq_dev;
        double t = i / SAMPLING_FREQ;
        cover[i] = sin(2 * PI * freq * t);
    }
    
    return 0;
}

int modulate_digital_amplitude(double *cover, const int cover_len, const unsigned char *message, const int msg_len) {
    if (cover == nullptr || message == nullptr || cover_len <= 0 || msg_len <= 0) {
        return -1;
    }
    
    int samples_per_bit = cover_len / msg_len;
    
    for (int i = 0; i < msg_len; i++) {
        double amp = message[i] ? 1.0 : 0.1;
        for (int j = 0; j < samples_per_bit && i * samples_per_bit + j < cover_len; j++) {
            double t = (i * samples_per_bit + j) / SAMPLING_FREQ;
            cover[i * samples_per_bit + j] = amp * sin(2 * PI * CARRIER_FREQ * t);
        }
    }
    
    return 0;
}

int modulate_analog_amplitude(double *cover, const int cover_len, const double *message, const int msg_len) {
    if (cover == nullptr || message == nullptr || cover_len <= 0 || msg_len <= 0) {
        return -1;
    }
    
    for (int i = 0; i < cover_len; i++) {
        int msg_index = i * msg_len / cover_len;
        double amp = 0.5 + 0.5 * message[msg_index];
        double t = i / SAMPLING_FREQ;
        cover[i] = amp * sin(2 * PI * CARRIER_FREQ * t);
    }
    
    return 0;
}

int modulate_digital_phase(double *cover, const int cover_len, const unsigned char *message, const int msg_len) {
    if (cover == nullptr || message == nullptr || cover_len <= 0 || msg_len <= 0) {
        return -1;
    }
    
    int samples_per_bit = cover_len / msg_len;
    
    for (int i = 0; i < msg_len; i++) {
        double phase = message[i] ? PI : 0;
        for (int j = 0; j < samples_per_bit && i * samples_per_bit + j < cover_len; j++) {
            double t = (i * samples_per_bit + j) / SAMPLING_FREQ;
            cover[i * samples_per_bit + j] = sin(2 * PI * CARRIER_FREQ * t + phase);
        }
    }
    
    return 0;
}

int modulate_analog_phase(double *cover, const int cover_len, const double *message, const int msg_len) {
    if (cover == nullptr || message == nullptr || cover_len <= 0 || msg_len <= 0) {
        return -1;
    }
    
    for (int i = 0; i < cover_len; i++) {
        int msg_index = i * msg_len / cover_len;
        double phase = message[msg_index] * PI;
        double t = i / SAMPLING_FREQ;
        cover[i] = sin(2 * PI * CARRIER_FREQ * t + phase);
    }
    
    return 0;
}
