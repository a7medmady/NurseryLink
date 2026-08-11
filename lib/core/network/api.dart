class Api {
  // auth 
  static const baseUrl = 'http://10.0.2.2:5007/api';
  String login = '$baseUrl/auth/login';
  String getMe = '$baseUrl/auth/me';

  // admin
  String admin = '$baseUrl/admin';

  // parent
  String parent = '$baseUrl/parent';

  // teacher
  String teacher = '$baseUrl/teacher';



}