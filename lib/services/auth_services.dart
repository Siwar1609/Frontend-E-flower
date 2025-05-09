import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<UserCredential?> loginWithGoogle() async{
    try{
      final googleUser = await GoogleSignIn().signIn();
      final googleAuth = await googleUser?.authentication;
      final cred = GoogleAuthProvider.credential(
        idToken: googleAuth?.idToken, accessToken:googleAuth?.accessToken);
      
      return await _auth.signInWithCredential(cred);
      }catch(e){
        print(e.toString());
      }
      return null;
  }


  Future<User?> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String city,
  }) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _firestore.collection('users').doc(userCredential.user?.uid).set({
        'email': email,
        'firstName': firstName,
        'lastName': lastName,
        'city': city,
        'favorites': [],
        'createdAt': FieldValue.serverTimestamp(),
      });

      return userCredential.user;
    } catch (e) {
      print('Error during sign up: $e');
      return null;
    }
  }
  
}