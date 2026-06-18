import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// Global access node for state authentication listeners
final ValueNotifier<AuthServices> authServices = ValueNotifier(AuthServices());

class AuthServices {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // Safe exposure of current authenticated instance parameters
  User? get currentUser => _firebaseAuth.currentUser;

  // Access stream to listen to active user token session states automatically
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  // --- Sign In Action ---
  Future<UserCredential> signIn({
    required String emailAddress,
    required String userpassword,
  }) async {
    return await _firebaseAuth.signInWithEmailAndPassword(
      email: emailAddress,
      password: userpassword,
    );
  }

  // --- Registration Action ---
  Future<UserCredential> register({
    required String emailAddress,
    required String userpassword,
  }) async {
    return await _firebaseAuth.createUserWithEmailAndPassword(
      email: emailAddress,
      password: userpassword,
    );
  }

  // --- Sign Out Action ---
  Future<void> signout() async {
    await _firebaseAuth.signOut();
  }

  // --- Out-of-App Password Reset Trigger ---
  Future<void> resetPassword({required String emailAddress}) async {
    await _firebaseAuth.sendPasswordResetEmail(email: emailAddress);
  }

  // --- Safe Username Identity Mutation ---
  Future<void> updateUsername({required String username}) async {
    final User? user = currentUser;
    if (user != null) {
      await user.updateDisplayName(username);
      await user.reload(); // Re-syncs local client parameters with server cache nodes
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
      // High-security verification checkpoint clearance parameter
      AuthCredential credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      
      // Submit explicit credentials barrier challenge directly to server
      await user.reauthenticateWithCredential(credential);
      
      // Wipe remote storage node records matching authentication token keys
      await user.delete();
      
      // Formally invalidate cached application memory instances
      await _firebaseAuth.signOut();
    } else {
      throw FirebaseAuthException(
        code: 'no-current-user',
        message: 'Account deletion failed: Active session signature not detected.',
      );
    }
  }
}