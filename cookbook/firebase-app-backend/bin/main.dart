import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_cookbook_firebase_app_backend/firebase_app_backend_stack.dart';

Future<void> main() async {
  await pulumi.Deployment.run(() => FirebaseAppBackendStack());
}
