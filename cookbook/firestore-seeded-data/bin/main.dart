import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_dart_cookbook_firestore_seeded_data/firestore_seeded_data_stack.dart';

Future<void> main() async {
  await pulumi.Deployment.run(() => FirestoreSeededDataStack());
}
