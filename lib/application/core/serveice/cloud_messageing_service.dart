import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CloudMessageingService {
  CloudMessageingService(this.firebaseMessaging);

  final FirebaseMessaging firebaseMessaging;

  Future<String?> getFcmToken() async {
    return firebaseMessaging.getToken();
  }
}
