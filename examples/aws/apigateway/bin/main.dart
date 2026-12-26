import 'package:aws_dart_apigateway/stack.dart' as app;
import 'package:pulumi/pulumi.dart' as pulumi;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.ApiGatewayStack());
}
