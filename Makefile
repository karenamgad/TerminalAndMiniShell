

CXX = g++
CXXFLAGS = -Wall -g
TARGET = myshell
OBJS = command.o tokenizer.o


all: $(TARGET)


$(TARGET): $(OBJS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJS)


command.o: command.cc command.h tokenizer.h
	$(CXX) $(CXXFLAGS) -c command.cc

tokenizer.o: tokenizer.cc tokenizer.h
	$(CXX) $(CXXFLAGS) -c tokenizer.cc



test:
	@chmod +x run_all_and_sum.sh
	@./run_all_and_sum.sh


clean:
	rm -f $(OBJS) $(TARGET)

