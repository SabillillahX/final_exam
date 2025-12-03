import 'package:flutter_dotenv/flutter_dotenv.dart';

class Api {
  static final domain = dotenv.get('DOMAIN');
  static  final googleClientId = dotenv.get('GOOGLE_CLIENT_ID');

  // Auth path
  static const authPath = 'auth';

  // User path
  static const userPath = 'user';

  // GET - Fetch user
  static const getUser = userPath;

  // POST - Login with email
  static const login = 'login';

  // POST - Register with email
  static const register = 'register';

  // POST - Google OAuth (Login)
    static const googleAuth = '$authPath/google/mobile';
}