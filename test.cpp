#include <iostream>
#include "practice3_2.h"

const int SIGNAL_SIZE = 1000;
const int MESSAGE_SIZE = 10;

void print_signal(const char* name, double* signal, int size, int max_samples = 20) {
    std::cout << name << ": ";
    for (int i = 0; i < max_samples && i < size; i++) {
        std::cout << signal[i] << " ";
    }
    if (size > max_samples) {
        std::cout << "...";
    }
    std::cout << std::endl;
}

void print_digital_message(const char* name, unsigned char* message, int size) {
    std::cout << name << ": ";
    for (int i = 0; i < size; i++) {
        std::cout << (int)message[i] << " ";
    }
    std::cout << std::endl;
}

int main() {
    // 测试生成载体信号
    double cover[SIGNAL_SIZE];
    int result = generate_cover_signal(cover, SIGNAL_SIZE);
    if (result == 0) {
        std::cout << "生成载体信号成功" << std::endl;
        print_signal("载体信号", cover, SIGNAL_SIZE);
    } else {
        std::cout << "生成载体信号失败" << std::endl;
    }
    
    // 测试生成数字调制信号
    unsigned char digital_message[MESSAGE_SIZE];
    result = simulate_digital_modulation_signal(digital_message, MESSAGE_SIZE);
    if (result == 0) {
        std::cout << "生成数字调制信号成功" << std::endl;
        print_digital_message("数字调制信号", digital_message, MESSAGE_SIZE);
    } else {
        std::cout << "生成数字调制信号失败" << std::endl;
    }
    
    // 测试生成模拟调制信号
    double analog_message[SIGNAL_SIZE];
    result = simulate_analog_modulation_signal(analog_message, SIGNAL_SIZE);
    if (result == 0) {
        std::cout << "生成模拟调制信号成功" << std::endl;
        print_signal("模拟调制信号", analog_message, SIGNAL_SIZE);
    } else {
        std::cout << "生成模拟调制信号失败" << std::endl;
    }
    
    // 测试数字频率调制
    double digital_fm[SIGNAL_SIZE];
    for (int i = 0; i < SIGNAL_SIZE; i++) {
        digital_fm[i] = cover[i];
    }
    result = modulate_digital_frequency(digital_fm, SIGNAL_SIZE, digital_message, MESSAGE_SIZE);
    if (result == 0) {
        std::cout << "数字频率调制成功" << std::endl;
        print_signal("数字调频信号", digital_fm, SIGNAL_SIZE);
    } else {
        std::cout << "数字频率调制失败" << std::endl;
    }
    
    // 测试模拟频率调制
    double analog_fm[SIGNAL_SIZE];
    for (int i = 0; i < SIGNAL_SIZE; i++) {
        analog_fm[i] = cover[i];
    }
    result = modulate_analog_frequency(analog_fm, SIGNAL_SIZE, analog_message, SIGNAL_SIZE);
    if (result == 0) {
        std::cout << "模拟频率调制成功" << std::endl;
        print_signal("模拟调频信号", analog_fm, SIGNAL_SIZE);
    } else {
        std::cout << "模拟频率调制失败" << std::endl;
    }
    
    // 测试数字幅度调制
    double digital_am[SIGNAL_SIZE];
    for (int i = 0; i < SIGNAL_SIZE; i++) {
        digital_am[i] = cover[i];
    }
    result = modulate_digital_amplitude(digital_am, SIGNAL_SIZE, digital_message, MESSAGE_SIZE);
    if (result == 0) {
        std::cout << "数字幅度调制成功" << std::endl;
        print_signal("数字调幅信号", digital_am, SIGNAL_SIZE);
    } else {
        std::cout << "数字幅度调制失败" << std::endl;
    }
    
    // 测试模拟幅度调制
    double analog_am[SIGNAL_SIZE];
    for (int i = 0; i < SIGNAL_SIZE; i++) {
        analog_am[i] = cover[i];
    }
    result = modulate_analog_amplitude(analog_am, SIGNAL_SIZE, analog_message, SIGNAL_SIZE);
    if (result == 0) {
        std::cout << "模拟幅度调制成功" << std::endl;
        print_signal("模拟调幅信号", analog_am, SIGNAL_SIZE);
    } else {
        std::cout << "模拟幅度调制失败" << std::endl;
    }
    
    // 测试数字相位调制
    double digital_pm[SIGNAL_SIZE];
    for (int i = 0; i < SIGNAL_SIZE; i++) {
        digital_pm[i] = cover[i];
    }
    result = modulate_digital_phase(digital_pm, SIGNAL_SIZE, digital_message, MESSAGE_SIZE);
    if (result == 0) {
        std::cout << "数字相位调制成功" << std::endl;
        print_signal("数字调相信号", digital_pm, SIGNAL_SIZE);
    } else {
        std::cout << "数字相位调制失败" << std::endl;
    }
    
    // 测试模拟相位调制
    double analog_pm[SIGNAL_SIZE];
    for (int i = 0; i < SIGNAL_SIZE; i++) {
        analog_pm[i] = cover[i];
    }
    result = modulate_analog_phase(analog_pm, SIGNAL_SIZE, analog_message, SIGNAL_SIZE);
    if (result == 0) {
        std::cout << "模拟相位调制成功" << std::endl;
        print_signal("模拟调相信号", analog_pm, SIGNAL_SIZE);
    } else {
        std::cout << "模拟相位调制失败" << std::endl;
    }
    
    return 0;
}
