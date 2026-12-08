CXX      ?= g++
CXXFLAGS ?= -std=c++17 -O2 -Wall

switchos: AtruegamersOS.cpp
	$(CXX) $(CXXFLAGS) AtruegamersOS.cpp -o switchos

run: switchos
	./switchos

clean:
	rm -f switchos

.PHONY: run clean
