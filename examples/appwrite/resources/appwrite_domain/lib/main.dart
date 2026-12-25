import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_domain/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteDomainStack extends pulumi.Stack {
  AppwriteDomainStack() {
    final example = appwrite.Domain(
      'example',
      args: appwrite.DomainArgs(domain: "example.com".output()),
    );

    registerOutputs(<String, Object?>{'exampleId': example.organizationId});
  }
}
