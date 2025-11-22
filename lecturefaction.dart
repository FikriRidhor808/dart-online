// 1. Membuat fungsi calculateScore
int calculateScore(int initialScore, int bonus) {
  return initialScore + bonus;
}

// 2. Fungsi main
void main() {
  final finalResult = calculateScore(90, 5);
  print('The final total score is: $finalResult');
}
