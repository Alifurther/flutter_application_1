import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // Safe exposure of current authenticated instance parameters
  User? get currentUser => _firebaseAuth.currentUser;

  // Access stream to listen to active user token session states automatically
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  // --- Sign In Action ---
  Future<User?> signIn({
    required String emailAddress,
    required String userpassword,
  }) async {
    try {
      UserCredential credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: emailAddress,
        password: userpassword,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      // Re-throw to handle error custom UI messaging explicitly downstream
      throw _handleAuthException(e);
    }
  }

  // --- Registration Action ---
  Future<User?> register({
    required String emailAddress,
    required String userpassword,
  }) async {
    try {
      UserCredential credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: emailAddress,
        password: userpassword,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // --- Sign Out Action ---
  Future<void> signout() async {
    await _firebaseAuth.signOut();
  }

  // --- Out-of-App Password Reset Trigger ---
  Future<void> resetPassword({required String emailAddress}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: emailAddress);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // --- Safe Username Identity Mutation ---
  Future<void> updateUsername({required String username}) async {
    final User? user = currentUser;
    if (user != null) {
      try {
        await user.updateDisplayName(username);
        await user.reload(); // Re-syncs local client parameters with server cache nodes
      } on FirebaseAuthException catch (e) {
        throw _handleAuthException(e);
      }
    } else {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'Identity transformation aborted: No active user authenticated.',
      );
    }
  }

  // --- Irreversible Account Purge Block ---
  Future<void> deleteAccount({
    required String email,
    required String password,
  }) async {
    final User? user = currentUser;
    
    if (user != null) {
      try {
        // High-security verification checkpoint clearance parameter
        AuthCredential credential = EmailAuthProvider.credential(
          email: email,
          password: password,
        );
        
        // Submit explicit credentials barrier challenge directly to server
        await user.reauthenticateWithCredential(credential);
        
        // Wipe remote storage node records matching authentication token keys
        await user.delete();
      } on FirebaseAuthException catch (e) {
        throw _handleAuthException(e);
      }
    } else {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'Account deletion failed: Active session signature not detected.',
      );
    }
  }

  // Centralized error translation parser
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found matching that email address.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'email-already-in-use':
        return 'This email address is already registered.';
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'invalid-email':
        return 'The email address format is invalid.';
      default:
        return e.message ?? 'An unknown authentication error occurred.';
    }
  }
}