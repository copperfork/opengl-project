main: main.cpp glad/src/glad.c
	clang++ main.cpp glad/src/glad.c -lglfw3 -lGL -lX11 -lXrandr -lXi -lpthread -ldl -o main
