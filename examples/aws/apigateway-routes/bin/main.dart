import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:aws_dart_apigateway_routes/stack.dart' as app;

Future<void> main() async {
  await pulumi.Deployment.run(() => app.ApigatewayRoutesStack());
}
