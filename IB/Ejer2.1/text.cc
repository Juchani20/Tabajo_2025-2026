#include "guion_text.h"
#include<iostream>
#include<string>
#include<cctype>


void nex_ch(std::string word) {
    char new_ch;
    std::string new_word;

    for(char& ch : word) {
        if(isalpha(ch)) {
            if(isupper(ch)) {
                if(ch >= 'A' && ch < 'Z') {
                new_word += ch + 1;
                } else {new_word += 'A';}
            } else {
                if(ch >= 'a' && ch < 'z') {
                new_word += ch + 1;
                } else { new_word += 'a'; }
            }
        } else {
            new_word += ch;
        }
    }
    std::cout << new_word << " ";
}