#define N 3
int f(int a) { int s = 0; for (int i = 0; i < N; i++) s += a * i; return s; }
int main() { return f(2) == 6; }
