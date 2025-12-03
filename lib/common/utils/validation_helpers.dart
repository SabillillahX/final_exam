
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/utils.dart';
import 'package:intl/intl.dart';

class ValidationHelpers {
  static String? validateEmpty(String? value) {
    if (value == null || value.isEmpty) {
      return 'Harus diisi';
    }

    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Masukkan email anda';
    }

    final emailRegex =
        RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");

    if (!emailRegex.hasMatch(value)) {
      return 'Masukkan email yang valid';
    }

    if (value.contains(' ')) {
      return 'Email tidak boleh mengandung spasi';
    }

    return null;
  }

  static String? validateEmailNullable(String? value) {
    if (value == null || value.trim().isEmpty) return null;

    final emailRegex =
        RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");

    if (!emailRegex.hasMatch(value)) {
      return 'Masukkan email yang valid';
    }

    if (value.contains(' ')) {
      return 'Email tidak boleh mengandung spasi';
    }

    return null;
  }

  static String? validatePasswordRegister(String? value) {
    if (value!.isEmpty || value == '') {
      return 'Masukkan kata sandi';
    } else if (value.contains(' ')) {
      return 'Password tidak boleh mengandung spasi';
    } else if (!GetUtils.isLengthGreaterThan(value, 7)) {
      return 'Minimal 8 huruf';
    } else if (!RegExp(r"^(?=.*[a-z])").hasMatch(value)) {
      return "Masukkan 1 huruf kecil";
    } else if (!RegExp(r"^(?=.*[A-Z])").hasMatch(value)) {
      return "Masukkan 1 huruf besar";
    } else if (!RegExp(r"^(?=.*\d)").hasMatch(value)) {
      return "Masukkan setidaknya 1 angka";
    } else if (!RegExp(r"^(?=.*[!@#\$%^&*()\-_=+{};:,<.>]).*$")
        .hasMatch(value)) {
      return "Masukkan setidaknya 1 simbol";
    } else {
      return null;
    }
  }

  static String? validatePasswordLogin(String? value) {
    if (value!.isEmpty || value == '') {
      return 'Masukkan kata sandi';
    } else if (value.contains(' ')) {
      return 'Password tidak boleh mengandung spasi';
    } else if (!GetUtils.isLengthGreaterThan(value, 7)) {
      return 'Minimal 8 huruf';
    } else if (!RegExp(r"^(?=.*[a-z])").hasMatch(value)) {
      return "Masukkan 1 huruf kecil";
    } else if (!RegExp(r"^(?=.*[A-Z])").hasMatch(value)) {
      return "Masukkan 1 huruf besar";
    } else if (!RegExp(r"^(?=.*\d)").hasMatch(value)) {
      return "Masukkan setidaknya 1 angka";
    } else {
      return null;
    }
  }

  static String? validateConfirmPassword(
      {required String? confirmPassword, required String? password}) {
    if (confirmPassword!.isEmpty || confirmPassword == '') {
      return 'Masukkan ulang kata sandi';
    } else if (confirmPassword != password) {
      return 'Kata sandi tidak sesuai!';
    } else {
      return null;
    }
  }

  static String? validateFullname(String? value) {
    if (value!.isEmpty || value == ' ') {
      return 'Nama tidak boleh kosong';
    } else if (value.length < 4 || value.trim().length < 4) {
      return 'Minimal 4 karakter';
    } else if (RegExp(r'[0-9!@#$%^&*()_+{}\[\]:;<>,.?~\\-]').hasMatch(value)) {
      return 'Nama tidak boleh mengandung angka dan simbol!';
    } else {
      return null;
    }
  }

  static String? validateOTP(String? value) {
    if (value!.isEmpty || value == '') {
      return 'OTP tidak boleh kosong!';
    }
    return null;
  }

  static String? validatePhoneNumber(String? value) {
    if (value!.isEmpty || value == '') {
      return 'Nomor telepon tidak boleh kosong!';
    } else if (!RegExp(r"^(?=.*\d)").hasMatch(value)) {
      return "Masukkan setidaknya 1 angka";
    } else if (value.length < 9 || value.trim().length < 9) {
      return 'Minimal 9 angka';
    } else if (!RegExp(r'^08\d{1,12}$').hasMatch(value)) {
      return 'Nomor telepon tidak valid!';
    }
    return null;
  }

  static String? validateAddress(String? value) {
    if (value!.isEmpty || value == '') {
      return 'Alamat tidak boleh kosong!';
    } else if (!RegExp(r"^[a-zA-Z0-9\s,.'-]*$").hasMatch(value)) {
      return "Alamat hanya boleh berisi huruf dan angka!";
    } else if (value.length < 8) {
      return 'Masukkan alamat lebih detail!';
    } else if (value.length > 150) {
      return 'Maksimal 150 karakter!';
    }
    return null;
  }

  static String? validateLink(String? value) {
    // Regular expression for a valid URL
    final pattern =
        r'^(https:\/\/)(www\.)?[a-zA-Z0-9@:%._\+~#=]{2,256}\.[a-z]{2,6}\b([-a-zA-Z0-9@:%_\+.~#?&//=]*)';
    final regExp = RegExp(pattern);

    if (value!.isEmpty) {
      return 'URL tidak boleh kosong!';
    } else if (!regExp.hasMatch(value)) {
      return 'URL tidak valid!';
    }
    return null;
  }

  static String? validatePhoneNumberNullable(String? value) {
    if (value!.isNotEmpty) {
      if (!RegExp(r'^08\d{1,12}$').hasMatch(value)) {
        return 'Nomor telepon tidak valid!';
      }
    }
    return null;
  }

  static String? validateComment(String? value) {
    if (value!.length > 100) {
      return 'komentar maksimal 100 karakter';
    }
    if (value.isEmpty) {
      return 'Komentar tidak boleh kosong';
    }
    return null;
  }

  static String? validateDescriptionApplyCreator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Deskripsi harus diisi';
    }

    return null;
  }

  static String? validateReasonToDeleteAccount(String? value) {
    if (value == null || value.isEmpty || value == '') {
      return 'Alasan harus diisi';
    }

    return null;
  }

  static Future<List<ConnectivityResult>> checkConnection() async {
    return await (Connectivity().checkConnectivity());
  }

  static String formatDateTime(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd HH:mm').format(dateTime);
  }
}