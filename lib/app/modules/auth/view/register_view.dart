import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:final_exam/common/utils/responsive_constants.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/components/buttons/primary_button.dart';
import '../../../../common/components/custom_dialog.dart';
import '../../../../common/theme/colors.dart';
import '../../../../common/theme/fonts.dart';
import '../../../../common/utils/validation_helpers.dart';
import '../../../../widgets/router.dart';
import '../controller/auth_controller.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final authController = AuthController.instance;
  final _formKey = GlobalKey<FormState>();
  var _isPassObscure = true;
  var _isConfirmPassObscure = true;

  @override
  void dispose() {
    authController.nameController.clear();
    authController.emailController.clear();
    authController.passwordController.clear();
    authController.confirmPasswordController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ResponsiveConstants.init(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: primaryColor,
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveConstants.marginLarge,
                    vertical: ResponsiveConstants.marginLarge,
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
                    child: ListView(
                      padding: EdgeInsets.all(ResponsiveConstants.paddingLarge),
                      children: [
                        SizedBox(height: ResponsiveConstants.marginLarge),
                        _buildFormFields(),
                        SizedBox(height: ResponsiveConstants.marginXLarge),
                        _buildRegisterButton(),
                        SizedBox(height: ResponsiveConstants.marginLarge),
                        Text(
                          'Atau',
                          style: fontReguler.copyWith(
                            color: greyColor,
                            fontSize: 13,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: ResponsiveConstants.marginLarge),
                        // _buildRegisterWithGoogleButton(),
                        SizedBox(height: ResponsiveConstants.marginLarge),
                        _buildLoginTextButton(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        resizeToAvoidBottomInset: false,
      ),
    );
  }

  List<Widget> _buildHeaderText() {
    return [
      Text(
        'Buat Akun Baru!',
        style: fontReguler.copyWith(color: whiteColor, fontSize: 24),
        textAlign: TextAlign.center,
      ),
      SizedBox(height: ResponsiveConstants.marginLarge),
      SizedBox(height: ResponsiveConstants.marginLarge),
    ];
  }

  Widget _buildFormFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nama',
          style: fontReguler.copyWith(fontSize: 14, color: blackColor),
        ),
        SizedBox(height: ResponsiveConstants.marginMedium),
        _buildCustomSearchStyleTextField(
          controller: authController.nameController,
          hint: 'Masukkan nama lengkap',
          inputAction: TextInputAction.next,
          validator: ValidationHelpers.validateFullname,
        ),
        SizedBox(height: 16),
        Text(
          'Email',
          style: fontReguler.copyWith(fontSize: 14, color: blackColor),
        ),
        SizedBox(height: ResponsiveConstants.marginMedium),
        _buildCustomSearchStyleTextField(
          controller: authController.emailController,
          hint: 'Masukkan alamat email',
          inputAction: TextInputAction.next,
          inputType: TextInputType.emailAddress,
          validator: ValidationHelpers.validateEmail,
        ),
        SizedBox(height: 16),
        Text(
          'Password',
          style: fontReguler.copyWith(fontSize: 14, color: blackColor),
        ),
        SizedBox(height: ResponsiveConstants.marginMedium),
        _buildCustomSearchStyleTextField(
          controller: authController.passwordController,
          hint: 'Masukkan password',
          inputAction: TextInputAction.next,
          obscureText: _isPassObscure,
          validator: ValidationHelpers.validatePasswordRegister,
          suffixIcon: GestureDetector(
            onTap: () => setState(() => _isPassObscure = !_isPassObscure),
            child: Icon(
              _isPassObscure
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: Colors.grey[600],
            ),
          ),
        ),
        SizedBox(height: 16),
        Text(
          'Konfirmasi Password',
          style: fontReguler.copyWith(fontSize: 14, color: blackColor),
        ),
        SizedBox(height: ResponsiveConstants.marginMedium),
        _buildCustomSearchStyleTextField(
          controller: authController.confirmPasswordController,
          hint: 'Masukkan ulang password',
          inputAction: TextInputAction.done,
          obscureText: _isConfirmPassObscure,
          validator: (value) => ValidationHelpers.validateConfirmPassword(
            confirmPassword: value!,
            password: authController.passwordController.text.trim(),
          ),
          suffixIcon: GestureDetector(
            onTap: () =>
                setState(() => _isConfirmPassObscure = !_isConfirmPassObscure),
            child: Icon(
              _isConfirmPassObscure
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: Colors.grey[600],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCustomSearchStyleTextField({
    required TextEditingController controller,
    required String hint,
    required TextInputAction inputAction,
    TextInputType? inputType,
    bool obscureText = false,
    String? Function(String?)? validator,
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

  Widget _buildRegisterButton() {
    return PrimaryButton(
      onPressed: () => _handleRegisterButton(),
      height: 56,
      text: 'Daftar',
    );
  }

  // Widget _buildRegisterWithGoogleButton() {
  //   return BaseButtonIcon(
  //     onPressed: () async => await _handleRegisterButton(
  //       method: authController.googleOAuth(),
  //       isGoogleLogin: true,
  //     ),
  //     height: 70,
  //     icon: Image.asset(Asset.iconGoogle, width: 40),
  //   );
  // }

  Widget _buildLoginTextButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Sudah punya akun?', style: fontReguler.copyWith(fontSize: 15)),
        const SizedBox(width: 5),
        TextButton(
          onPressed: context.pop,
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(ResponsiveConstants.marginMedium),
              ),
            ),
          ),
          child: Text(
            'Masuk',
            style: fontReguler.copyWith(color: primaryColor, fontSize: 15),
          ),
        ),
      ],
    );
  }

  Future<void> _handleRegisterButton({bool isGoogleLogin = false}) async {
    final connection = await ValidationHelpers.checkConnection();
    if (connection.contains(ConnectivityResult.none)) {
      return showDialog(
        context: context,
        builder: (context) => const NoConnectionDialog(),
      );
    }

    if (!isGoogleLogin && !_formKey.currentState!.validate()) return;

    showDialog(
      context: context,
      builder: (context) => const LoadingAnimationDialog(),
    );

    await authController.registerWithEmail(
      name: authController.nameController.text.trim(),
      email: authController.emailController.text.trim(),
      password: authController.passwordController.text.trim(),
      confirmPassword: authController.confirmPasswordController.text.trim(),
    );

    // close the loading dialog
    if (mounted) context.pop();

    switch (authController.authStatusCode) {
      case 201:
        if (mounted) context.go(homeRoute);
      default:
    }
  }
}
