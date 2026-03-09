///teachers route
abstract class TeacherRoutes {
  static const String teacher = '/teacher';
  static const String dashboard = '$teacher/home';
  static const String myStudent = '$teacher/dashboard';
  static const String myClass = '$teacher/classes';
  static const String myCourse = '$teacher/courses';
  static const String account = '$teacher/account';


  static const String addNewCourse = '$teacher/add-course';
 


  static const String settings = '$teacher/settings';
  static const String subjectsAndCourses = '$teacher/subjects-and-courses';
  static const String feedback = '$teacher/feedback';
  static const String lessonsAndmodules = '$teacher/lessons-and-module';
  static const String taskAndQuizzes = '$teacher/task-and-quizzes';
  static const String students = '$teacher/enrolled-students';
  static const String studentProfileRelative = 'profile';
  static const String studentProfile = '$students/$studentProfileRelative';


  
}