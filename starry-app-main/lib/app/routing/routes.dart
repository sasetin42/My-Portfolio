abstract class OnBoardingRoutes {
  static const String splash = '/splash';
  static const String onBoarding = '/on-boarding';
  static const String getStarted = '$onBoarding/get-started';
  static const String authChoice = '$onBoarding/auth-choice';
}

abstract class AuthenticationRoutes {
  // static const String authChoice = '$getStarted/$authChoiceRelative';

  static const String auth = '/auth';
  static const String login = '$auth/login';
  static const String loginTeacher = '$auth/login';
  static const String roles = '$login/role';

  static const String signup = '$auth/signup';
  static const String verifyEmail = '$auth/verify/:email';
  static const String forgotPassword = '$auth/forgot-password';
  static const String resetPassword = '$auth/reset-password';

  static const String setupAccountRelative = "$auth/setup-account";
  static const String setupAccount =
      '$setupAccountRelative/setup-account/:email';
  static String setupAccountRoutesHelper(String email) =>
      '$setupAccountRelative/setup-account/$email';
  static const String termsAndCondition = '$auth/terms-and-condition';
  static const String welcome = '$auth/welcome';
  static const String avatarSelection = '$auth/avatar-selection';
  static const String signUpRelative = 'sign-up';

  //=========

  static const String verifiedRelative = 'verified';
  static const String verifyOTP = '$auth/verify-otp';
  static const String verifiedEmail = '$auth/verified-email';
  static const String welcoming = '$auth/welcome';
  static const String studentLoginRelative = 'studentLogin';
}

///Students Route
abstract class StudentRoutes {
  static const String student = '/student';

  static const String homeRelative = 'home';

  static const String classesRelative = 'classes';
  static const String scheduleRelative = 'schedule';
  static const String profileRelative = 'profile';

  //notification
  static const String notificationRelative = 'notification';
  static const String notification = '/$notificationRelative/:userId';
  static String notificationRoutesHelper(String userId) =>
      '/$notificationRelative/$userId';

  //course details
  static const String courseRelative = 'course';
  static const String courseDetail = '/$courseRelative/:courseId';
  static String courseRoutesHelper(String courseId) =>
      '/$courseRelative/$courseId';

  //teacher profile details
  static const String teacherRelative = '/student/teacher-profile';
  static const String teacherProfileDetails = '$teacherRelative/:teacherId';
  static String teacherDetailsRoutesHelper(String teacherId) =>
      '$teacherRelative/$teacherId';

  //dashboad screen routes
  static const String dashboad = '$student/dashboard';

  //enrolled courses
  static const String enrolledCourses = '$student/enrolled-courses';

  //transaction details
  static const String transaction = '/transaction';
  static const String transactionDetails = '$transaction/details/:trasactionId';
  static String transactionDetailsRoutesHelper(String transactionId) =>
      '$transaction/details/$transactionId';

  // =========

  //home Screen
  static const String home = '$student/home';
  static const String allCourses = '$student/all-courses';

  //add points screen routes
  static const String addPointsStudent = '$student/add-points';

  //My Class Screen
  static const String myClass = '$student/my-class';
  //Class list - based on the date
  static const String myClassListRelative = 'my-class';
  static const String classList = "/$myClassListRelative/:date";
  static String myClassListRoutesHelper(String date) =>
      "/$myClassListRelative/$date";
  //class details
  static const String myClassDetailsRelative = ':classId';
  // static const String myClassDetails = '$classList/:class-id';
  static String myClassDetailsRoutesHelper(String date ,String classId) =>
      '/$myClassListRelative/$date/$classId';

  static const String wishlist = '$student/wishlist';

  //transaction history Screen
  static const String transactionHistory = '$student/transaction-history';
  //message Screen
  static const String message = '$student/message';
  //saved files Screen
  static const String savedFiles = '$student/saved-files';

  //list of teacher screen
  static const String teachers = '$student/teacher';
  static const String teacherProfile = '$teachers/:id';
  static String teacherProfilePath(String id) => '$teachers/$id';

  //

  static const String schedule = '$student/schedule';
  static const String profile = '$student/profile';

  static const String teacherDetails = '/teacher-details';

  static const String meetConference = '$student/meeting';

  static const String course = '/course';
  // static const String courseDetails = '/';

  /// setting screens
  static const String studentSettings = '$student/studentSettings';
  static const String editPersonalDetailsRelative = 'edit-personal-details';
  static const String editPersonalDetails =
      '$studentSettings/$editPersonalDetailsRelative';

  //help and support screens
  static const String helpAndSupport = '/help-and-support';
  static const String supportTicket = '$helpAndSupport/$supportTicketRelative';
  static const String supportTicketRelative = 'support-ticket';
  static const String getHelp = '$helpAndSupport/$getHelpRelative';
  static const String getHelpRelative = 'get-help';
}



abstract class LoadingStatesRoutes {
  static const String loadingFullScreen = '/loading';
}
