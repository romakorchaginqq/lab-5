all: obi_simple

obi_simple: main_simple.o obi_simple.o
 gcc -o obi_simple main_simple.o obi_simple.o

main_simple.o: main_simple.c obi_simple.h
 gcc -c main_simple.c

obi_simple.o: obi_simple.c obi_simple.h
 gcc -c obi_simple.c

clean:
 rm -f *.o obi_simple obi_data.txt

run: all
 ./obi_simple
