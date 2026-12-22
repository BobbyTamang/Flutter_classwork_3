class Student {
  Student(this.name, this.roll, this.course);

  final String name;
  final String roll;
  final String course;
}

// Kept outside the page so the list survives leaving and reopening it.
final List<Student> students = [
  Student('Aarav Sharma', '1', 'BCA'),
  Student('Sita Thapa', '2', 'BIT'),
];
