import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_function_variable/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteFunctionVariableStack extends pulumi.Stack {
  AppwriteFunctionVariableStack() {
    final config = pulumi.Config('appwrite');

    final apiUrl = appwrite.FunctionVariable(
      'api_url',
      args: appwrite.FunctionVariableArgs(
        functionId: config.require('helloWorldId').output(),
        key: "API_URL".output(),
        value: "https://api.example.com".output(),
      ),
    );

    final secretKey = appwrite.FunctionVariable(
      'secret_key',
      args: appwrite.FunctionVariableArgs(
        functionId: config.require('helloWorldId').output(),
        key: "SECRET_KEY".output(),
        value: config.require('secretKey').output(),
        secret: true.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'apiUrlId': apiUrl.projectId,
      'secretKeyId': secretKey.projectId,
    });
  }
}
