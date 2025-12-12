import 'package:firebase_core/firebase_core.dart';
import 'package:smartnews/firebase_options.dart';

Future<void> fireBaseConnect() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
}