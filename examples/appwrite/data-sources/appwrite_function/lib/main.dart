import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_function/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteFunctionDataStack extends pulumi.Stack {
  AppwriteFunctionDataStack() {
    final helloWorld = appwrite.getFunctionOutput(
      appwrite.GetFunctionArgs(id: "64f2cd7e27bda9f23ab6".output()),
    );

    registerOutputs(<String, Object?>{
      'function_runtime': helloWorld.apply((r) => r.runtime),
    });
  }
}
