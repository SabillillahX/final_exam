

// class GoogleSignIn {
//   final _googleSignIn = GoogleSignIn.instance;
//   bool _isGoogleSignInInitialized = false;

//   GoogleSignIn() {
//     _initializeGoogleSignIn();
//   }

//   Future<void> _initializeGoogleSignIn() async {
//     try {
//       await _googleSignIn.initialize();
//       _isGoogleSignInInitialized = true;
//     } catch (e) {
//       print('Failed to initialize Google Sign-In: $e');
//     }
//   }

//   /// Always check Google sign in initialization before use
//   Future<void> ensureGoogleSignInInitialized() async {
//     if (!_isGoogleSignInInitialized) {
//       await _initializeGoogleSignIn();
//     }
//   }
// }