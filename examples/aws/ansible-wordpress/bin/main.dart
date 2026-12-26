import 'package:pulumi/pulumi.dart' as pulumi;

import '../lib/stack.dart';

void main() {
  pulumi.Deployment.run(() => AnsibleWordpressStack());
}
