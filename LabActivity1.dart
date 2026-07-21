import 'dart:io';

void main() {
  bool running = true;

  while (running) {
    print('\n=== Aliah Budget and Grade Tracker ===');
    print('1. Budget Tracker');
    print('2. Grade Calculator');
    print('3. Exit');

    stdout.write('Choose an option: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        budgetTracker();
        break;

      case '2':
        gradeCalculator();
        break;

      case '3':
        running = false;
        print('Goodbye Aliah!');
        break;

      default:
        print('Invalid Option, try again');
    }
  }
}



void budgetTracker() {
  print('\n=== Budget Tracker ===');

  stdout.write('Enter monthly allowance: ');
  double? allowance =
      double.tryParse(stdin.readLineSync() ?? '');

  if (allowance == null || allowance <= 0) {
    print('Invalid allowance');
    return;
  }


  stdout.write('Food expense: ');
  double? food =
      double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Transportation expense: ');
  double? transport =
      double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('School materials expense: ');
  double? school =
      double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Other expenses: ');
  double? others =
      double.tryParse(stdin.readLineSync() ?? '');


  if (food == null ||
      transport == null ||
      school == null ||
      others == null) {

    print('Invalid expense input');
    return;
  }


  double totalExpenses = food + transport + school + others;
  double remaining = allowance - totalExpenses;


  double percentFood = (food / allowance) * 100;
  double percentTransport = (transport / allowance) * 100;
  double percentSchool = (school / allowance) * 100;
  double percentOthers = (others / allowance) * 100;


  print('\n=== Budget Result ===');
  print('Total Expenses: $totalExpenses');
  print('Remaining Money: $remaining');

  print('\nPercentage:');
  print('Food: $percentFood%');
  print('Transportation: $percentTransport%');
  print('School: $percentSchool%');
  print('Others: $percentOthers%');


  if (totalExpenses > allowance) {
    print('Warning: Your plan exceeds your allowance!');
  } 
  else if (totalExpenses == allowance) {
    print('You are spending exactly your allowance. No savings left.');
  } 
  else if (totalExpenses < allowance &&
      remaining >= allowance * 0.20) {

    print('Great! You are saving at least 20% of your allowance.');
  } 
  else {
    print('You are within budget, but your savings are less than 20%.');
  }
}



void gradeCalculator() {

  print('\n=== Grade Calculator ===');

  stdout.write('How many quizzes: ');
  int? quizzes =
      int.tryParse(stdin.readLineSync() ?? '');


  if (quizzes == null || quizzes <= 0) {
    print('Invalid number of quizzes');
    return;
  }


  double totalQuiz = 0;


  for (int i = 0; i < quizzes; i++) {

    stdout.write('Enter quiz ${i + 1} score: ');

    double? score =
        double.tryParse(stdin.readLineSync() ?? '');


    if (score != null) {
      totalQuiz += score;
    } 
    else {
      print('Invalid score');
      i--;
    }
  }


  double quizAverage = totalQuiz / quizzes;


  stdout.write('Enter Midterm Score: ');
  double? midterm =
      double.tryParse(stdin.readLineSync() ?? '');


  stdout.write('Enter Final Score: ');
  double? finalScore =
      double.tryParse(stdin.readLineSync() ?? '');


  if (midterm == null || finalScore == null) {
    print('Invalid grade input');
    return;
  }


  double finalGrade =
      (quizAverage * 0.30) +
      (midterm * 0.30) +
      (finalScore * 0.40);



  print('\n=== Grade Result ===');
  print('Quiz Average: $quizAverage');
  print('Final Grade: $finalGrade');


  if (finalGrade >= 90) {
    print('Excellent, Aliah! Grade: A');
  }
  else if (finalGrade >= 80) {
    print('Very good, Aliah! Grade: B');
  }
  else if (finalGrade >= 70) {
    print('Good, Aliah! Grade: C');
  }
  else if (finalGrade >= 60) {
    print('Needs improvement. Grade: D');
  }
  else {
    print('At risk, Aliah. Grade: F');
  }

}