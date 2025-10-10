import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Stream para observar cambios en el estado de autenticación
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Usuario actual
  User? get currentUser => _auth.currentUser;

  // Registrar usuario con email y contraseña
  Future<UserCredential?> registerWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // Iniciar sesión con email y contraseña
  Future<UserCredential?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  // Iniciar sesión con Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      // Para web, usar signInWithPopup directamente
      if (kIsWeb) {
        GoogleAuthProvider googleProvider = GoogleAuthProvider();
        
        // Configurar scopes opcionales
        googleProvider.addScope('email');
        googleProvider.addScope('profile');
        
        // Usar signInWithPopup para web
        UserCredential result = await _auth.signInWithPopup(googleProvider);
        return result;
      } else {
        // Para móvil, usar el flujo tradicional con GoogleSignIn
        final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
        
        if (googleUser == null) {
          // El usuario canceló el inicio de sesión
          return null;
        }

        // Obtener los detalles de autenticación de la solicitud
        final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

        // Crear una credencial nueva
        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        // Una vez iniciado sesión, devolver el UserCredential
        UserCredential result = await _auth.signInWithCredential(credential);
        return result;
      }
    } catch (e) {
      throw 'Error al iniciar sesión con Google: ${e.toString()}';
    }
  }

  // Iniciar sesión con GitHub
  Future<UserCredential?> signInWithGitHub() async {
    try {
      GithubAuthProvider githubProvider = GithubAuthProvider();
      
      // Configurar scopes opcionales
      githubProvider.addScope('read:user');
      githubProvider.addScope('user:email');
      
      if (kIsWeb) {
        // Para web, usar signInWithPopup
        UserCredential result = await _auth.signInWithPopup(githubProvider);
        return result;
      } else {
        // Para móvil, usar signInWithProvider
        UserCredential result = await _auth.signInWithProvider(githubProvider);
        return result;
      }
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw 'Error al iniciar sesión con GitHub: ${e.toString()}';
    }
  }

  // Cerrar sesión
  Future<void> signOut() async {
    if (kIsWeb) {
      // En web, solo cerrar sesión de Firebase
      await _auth.signOut();
    } else {
      // En móvil, cerrar sesión de ambos servicios
      await Future.wait([
        _auth.signOut(),
        _googleSignIn.signOut(), // Solo en móvil
      ]);
    }
  }

  // Manejo de excepciones de Firebase Auth
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No se encontró ningún usuario con este correo electrónico.';
      case 'wrong-password':
        return 'Contraseña incorrecta.';
      case 'email-already-in-use':
        return 'Ya existe una cuenta con este correo electrónico.';
      case 'weak-password':
        return 'La contraseña es muy débil. Debe tener al menos 6 caracteres.';
      case 'invalid-email':
        return 'El formato del correo electrónico no es válido.';
      case 'user-disabled':
        return 'Esta cuenta ha sido deshabilitada.';
      case 'too-many-requests':
        return 'Demasiados intentos fallidos. Intenta de nuevo más tarde.';
      case 'account-exists-with-different-credential':
        return 'Ya existe una cuenta con el mismo email pero con un proveedor diferente.';
      case 'invalid-credential':
        return 'Las credenciales proporcionadas no son válidas.';
      case 'operation-not-allowed':
        return 'Este método de inicio de sesión no está habilitado.';
      case 'user-mismatch':
        return 'Las credenciales no coinciden con el usuario previamente autenticado.';
      case 'requires-recent-login':
        return 'Esta operación requiere una autenticación reciente.';
      case 'quota-exceeded':
        return 'Se ha excedido la cuota del proyecto.';
      case 'app-deleted':
        return 'Esta instancia de FirebaseApp ha sido eliminada.';
      case 'invalid-api-key':
        return 'La clave API proporcionada no es válida.';
      case 'network-request-failed':
        return 'Error de red. Verifica tu conexión a internet.';
      case 'internal-error':
        return 'Error interno del servidor. Intenta de nuevo más tarde.';
      default:
        return 'Ha ocurrido un error: ${e.message}';
    }
  }
}
