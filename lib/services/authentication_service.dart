import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:notelytics/models/user_model.dart';
import 'package:stacked/stacked.dart';

abstract class IAuthenticationService {
  Future<bool> signUpUser({
    required String email,
    required String password,
    String? fullName,
  });
  Future<bool> loginUser({required String email, required String password});
  Future<void> resendVerificationEmail({
    required String email,
    required String password,
  });
  Future<bool> logoutUser();
  Future<void> createUserInFirestore({
    required User user,
    String? fullName,
  });
  Future<UserModel> fetchCurrentUserModel(String uid);
  Future<bool> sendPasswordResetEmail({required String email});
}

class AuthenticationService
    with ListenableServiceMixin
    implements IAuthenticationService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  AuthenticationService() {
    listenToReactiveValues([
      _currentUser,
      _currentUserModel,
    ]);
    // Initialize with current user from Firebase (persisted session)
    _currentUser.value = _firebaseAuth.currentUser;
    
    //listen to auth state changes
    _firebaseAuth.authStateChanges().listen((user) async {
      _currentUser.value = user;
      if (user != null) {
        await user.reload();
        // Update the value again after reload to get fresh emailVerified status
        _currentUser.value = _firebaseAuth.currentUser;
      }
    });
  }

  // Reactive user
  final ReactiveValue<User?> _currentUser = ReactiveValue<User?>(null);
  User? get currentUser => _currentUser.value;

  //Reactive user Model
  final ReactiveValue<UserModel?> _currentUserModel =
      ReactiveValue<UserModel?>(null);
  UserModel? get currentUserModel => _currentUserModel.value;
  bool get isLoggedIn => currentUser != null;
  bool get isEmailVerified => currentUser?.emailVerified ?? false;
  bool get isGuest => currentUser?.isAnonymous ?? false;

  // sign up user
  @override
  Future<bool> signUpUser(
      {required String email,
      required String password,
      String? fullName}) async {
    try {
      final response = await _firebaseAuth.createUserWithEmailAndPassword(
          email: email, password: password);
      if (response.user != null) {
        final user = response.user!;
        await createUserInFirestore(user: user, fullName: fullName);
        await user.sendEmailVerification();
       
        return true;
      }
      return false;
    } catch (e) {
      throw e.toString().split('] ').last;
    }
  }

  // create user in firestore
  @override
  Future<void> createUserInFirestore({
    required User user,
    String? fullName,
  }) async {
    try {
      UserModel newUser = UserModel(
        uid: user.uid,
        email: user.email ?? '',
        fullName: fullName,
        createdAt: DateTime.now(),
        emailVerified: user.emailVerified,
      );
      await _firestore.collection('users').doc(user.uid).set(newUser.toMap());
    } catch (e) {
      throw e.toString().split('] ').last;
    }
  }

  @override
  Future<bool> loginUser(
      {required String email, required String password}) async {
    try {
      final response = await _firebaseAuth.signInWithEmailAndPassword(
          email: email, password: password);

      if (response.user != null) {
        final user = response.user;
        if (user?.emailVerified == true) {
          await fetchCurrentUserModel(user?.uid ?? '');
          return true;
        } else {
          await _firebaseAuth.signOut();
          throw 'Email not verified. Please verify your email before logging in.';
        }
      }
      return false;
    } catch (e) {
      throw e.toString().split('] ').last;
    }
  }

// fetch current user model
  @override
  Future<UserModel> fetchCurrentUserModel(String uid) async {
    try {
      final response = await _firestore.collection('users').doc(uid).get();
      if (response.exists) {
        UserModel userModel =
            UserModel.fromMap(response.data() ?? {}, response.id);
        _currentUserModel.value = userModel;
        return userModel;
      } else {
        throw 'User data not found';
      }
    } catch (e) {
      throw e.toString().split(']').last;
    }
  }

  // resend verification email
  @override
  Future<void> resendVerificationEmail({
    required String email,
    required String password,
  }) async {
    try {
      // Sign in the user to get access to send verification email
      final response = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = response.user;
      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
        // Sign out after sending verification email
        await _firebaseAuth.signOut();
      } else if (user != null && user.emailVerified) {
        await _firebaseAuth.signOut();
        throw 'Email is already verified. Please login.';
      }
    } catch (e) {
      throw e.toString().split(']').last;
    }
  }
 
 // send password reset email
 @override
  Future<bool> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return true;
    } catch (e) {
      throw e.toString().split(']').last;
    }
  }

  // logout user
  @override
  Future<bool> logoutUser() async {
    try {
      await _firebaseAuth.signOut();
      return true;
    } catch (e) {
      throw e.toString().split('] ').last;
    }
  }
}
