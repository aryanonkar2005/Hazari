class AppRoutes {
  static const String intro = '/';
  static const String login = '/login';
  static const String otp = '/otp';
  static const String registerBusiness = '/registerBusiness';
  static const String employeeList = '/employeeList';
  static const String registerEmployee = '/registerEmployee';
  static const String home = '/home';
}

enum UserRole { admin, supervisor, employee }
var tempBName = '';
var addedEmps = [];