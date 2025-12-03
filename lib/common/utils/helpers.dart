
import 'package:get_storage/get_storage.dart';

import '../../widgets/service_locator.dart';
import '../theme/sizing.dart';

int evaluateUserStatusEmailLogin(Map<String, dynamic> userMap) {
  if (userMap['delete_confirmation'] != null) {
    sl.get<GetStorage>().write('isLogin', false);
    return userMap['deleted_at'] == null ? 204 : 205;
  }

  if (userMap['email_verified_at'] == null) return 203;

  sl.get<GetStorage>().write('isVerified', true);
  if (userMap['type'] != 'USER') return 201;

  if ((userMap['user_interests'] as List).isEmpty) {
    return 202;
  }
  return 200;
}

int evaluateUserStatusGoogleLogin(Map<String, dynamic> userMap) {
  if (userMap['delete_confirmation'] != null) {
    sl.get<GetStorage>().write('isLogin', false);
    sl.get<GetStorage>().write('isGoogleLogin', false);
    return userMap['deleted_at'] == null ? 204 : 205;
  }

  if (userMap['type'] != 'USER') return 201;
  if ((userMap['user_interests'] as List).isEmpty) return 202;
  return 200;
}

String parseErrorRegister(Map<String, dynamic> errors) {
  if (errors.containsKey('message')) return errors['message'];

  return errors.entries.map((entry) {
    return (entry.value as List).map((message) => '$message').join('\n');
  }).join('\n');
}

double decideButtonRadius(double height) {
  switch (height) {
    case > 0 && <= 28:
      return roundedSmall;
    case > 28 && <= 44:
      return roundedMedium;
    default:
      return roundedLarge;
  }
}