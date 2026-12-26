import 'package:aws_dart_lambda_webserver/stack.dart' as app;
import 'package:pulumi/pulumi.dart' as pulumi;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.LambdaWebserverStack());
}
