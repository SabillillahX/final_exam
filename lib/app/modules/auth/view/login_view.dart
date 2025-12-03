import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:final_exam/common/utils/responsive_constants.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/components/asset/asset.dart';
import '../../../../common/components/buttons/primary_button.dart';
import '../../../../common/components/custom_dialog.dart';
import '../../../../common/theme/colors.dart';
import '../../../../common/theme/fonts.dart';
import '../../../../common/utils/validation_helpers.dart';
import '../../../../widgets/router.dart';
import '../controller/auth_controller.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final authController = AuthController.instance;
  final _formKey = GlobalKey<FormState>();

  var _isObscure = true;

  @override
  void dispose() {
    authController.emailController.clear();
    authController.passwordController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    

    ResponsiveConstants.init(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: primaryColor,
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Header section
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveConstants.paddingLarge,
                    vertical: ResponsiveConstants.paddingLarge,
                  ),
                  child: Column(children: _buildHeaderText()),
                ),
                // Form section with curved top corners
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: Offset(0, -2),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(ResponsiveConstants.paddingLarge),
                      child: Column(
                        children: [
                          SizedBox(height: ResponsiveConstants.paddingLarge),
                          _buildEmailAndPasswordForm(),
                          SizedBox(height: ResponsiveConstants.paddingLarge),
                          // _buildForgotPasswordButton(),
                          SizedBox(height: ResponsiveConstants.paddingLarge),
                          _buildButtonLogin(),
                          SizedBox(height: ResponsiveConstants.paddingLarge),
                          Text(
                            'Atau',
                            style: fontReguler.copyWith(
                              color: greyColor,
                              fontSize: 13,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: ResponsiveConstants.paddingLarge),
                          _buildButtonGoogleLogin(),
                          const Spacer(),
                          _buildGoToRegisterTextButton(),
                          SizedBox(height: ResponsiveConstants.paddingLarge),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildHeaderText() {
    return [
      Text(
        'Selamat Datang!',
        style: fontReguler.copyWith(color: whiteColor, fontSize: 24),
        textAlign: TextAlign.center,
      ),
      SizedBox(height: ResponsiveConstants.paddingLarge),
      // Image.asset(Asset.imageLogo),
      SizedBox(height: ResponsiveConstants.paddingLarge),
    ];
  }

  Widget _buildEmailAndPasswordForm() {
    return AutofillGroup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Email',
            style: fontReguler.copyWith(fontSize: 14, color: blackColor),
          ),
          SizedBox(height: ResponsiveConstants.paddingMedium),
          _buildCustomSearchStyleTextField(
            controller: authController.emailController,
            hint: 'Masukkan Email',
            inputAction: TextInputAction.next,
            inputType: TextInputType.emailAddress,
            validator: ValidationHelpers.validateEmail,
            autofillHints: [AutofillHints.email],
          ),
          SizedBox(height: 16),
          Text(
            'Password',
            style: fontReguler.copyWith(fontSize: 14, color: blackColor),
          ),
          SizedBox(height: ResponsiveConstants.paddingMedium),
          _buildCustomSearchStyleTextField(
            controller: authController.passwordController,
            hint: 'Masukkan password',
            inputAction: TextInputAction.done,
            obscureText: _isObscure,
            validator: ValidationHelpers.validatePasswordLogin,
            autofillHints: [AutofillHints.password],
            suffixIcon: GestureDetector(
              onTap: () => setState(() => _isObscure = !_isObscure),
              child: Icon(
                _isObscure
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomSearchStyleTextField({
    required TextEditingController controller,
    required String hint,
    required TextInputAction inputAction,
    TextInputType? inputType,
    bool obscureText = false,
    String? Function(String?)? validator,
    List<String>? autofillHints,
    Widget? suffixIcon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: inputType,
        textInputAction: inputAction,
        validator: validator,
        autofillHints: autofillHints,
        style: fontReguler.copyWith(fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: fontReguler.copyWith(
            fontSize: 14,
            color: Colors.grey[400],
          ),
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: primaryColor, width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.red, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.red, width: 1),
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  // Widget _buildForgotPasswordButton() {
  //   return Align(
  //     alignment: Alignment.centerRight,
  //     child: TextButton(
  //       onPressed: () => showModalBottomSheet(
  //         context: context,
  //         builder: (context) => const ForgotPasswordBottomSheet(),
  //         isScrollControlled: true,
  //       ),
  //       style: TextButton.styleFrom(
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.all(Radius.circular(ResponsiveConstants.paddingMedium)),
  //         ),
  //       ),
  //       child: Text(
  //         'Lupa Password?',
  //         style: fontReguler.copyWith(color: blackColor),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildButtonLogin() {
    return SizedBox(
      width: double.infinity,
      child: PrimaryButton(
        onPressed: _handleLoginWithEmail,
        height: 56,
        text: 'Masuk',
      ),
    );
  }

  Widget _buildButtonGoogleLogin() {
    return SizedBox(
      width: double.infinity,
      // child: BaseButtonIcon(
      //   onPressed: _handleLoginWithGoogle,
      //   height: 70,
      //   icon: Image.asset(Asset.iconGoogle, width: 40),
      // ),
      child: PrimaryButton(
        onPressed: _handleLoginWithGoogle,
        height: 56,
        text: 'Masuk dengan Google',
      ),
    );
  }

  Widget _buildGoToRegisterTextButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Belum punya akun?', style: fontReguler.copyWith(fontSize: 15)),
        const SizedBox(width: 5),
        TextButton(
          onPressed: () => context.push(registerRoute),
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(ResponsiveConstants.paddingMedium),
              ),
            ),
          ),
          child: Text(
            'Daftar',
            style: fontReguler.copyWith(color: primaryColor, fontSize: 15),
          ),
        ),
      ],
    );
  }

  Future<void> _handleLoginWithEmail() async {
    final connection = await ValidationHelpers.checkConnection();
    if (connection.contains(ConnectivityResult.none)) {
      return showDialog(
        context: context,
        builder: (context) => const NoConnectionDialog(),
      );
    }

    if (!_formKey.currentState!.validate()) return;

    showDialog(
      context: context,
      builder: (context) => const LoadingAnimationDialog(),
    );

    await authController.loginWithEmail(
      email: authController.emailController.text.trim(),
      password: authController.passwordController.text.trim(),
    );

    context.pop();

    await whenLoginSuccess(isGoogleLogin: false);
  }

  Future<void> _handleLoginWithGoogle() async {
    final connection = await ValidationHelpers.checkConnection();
    if (connection.contains(ConnectivityResult.none)) {
      return showDialog(
        context: context,
        builder: (context) => const NoConnectionDialog(),
      );
    }

    showDialog(
      context: context,
      builder: (context) => const LoadingAnimationDialog(),
    );

    await authController.googleOAuth();

    context.pop();

    await whenLoginSuccess(isGoogleLogin: true);
  }

  Future<void> whenLoginSuccess({required bool isGoogleLogin}) async {
    switch (authController.authStatusCode) {
      case 200:
        return successSnackBar('Login berhasil!');
      case 201:
        return context.go(homeRoute);
        return successSnackBar('Login berhasil! (go to home route)');
      case 202:
        // return context.go(selectInterestRouteFromLogin, extra: false);
        return context.go(homeRoute);
        return successSnackBar('202: go to select interest route from login');
      case 203:
        context.go(homeRoute);
        // context.push(otpRoute, extra: true);
        successSnackBar('203: go to otp route');
        break;
      case 204:
        if (isGoogleLogin) await authController.signOutGoogle();
        return showDialog(
          context: context,
          builder: (context) => const ErrorDialog(
            title: 'Gagal Login',
            message: 'Akun Anda sedang dalam proses penghapusan',
          ),
        );
      case 205:
        if (isGoogleLogin) await authController.signOutGoogle();
        return showDialog(
          context: context,
          builder: (context) => const ErrorDialog(
            title: 'Akun dihapus',
            message: 'Akun Anda sudah dihapus!',
          ),
        );
    }
  }
}
