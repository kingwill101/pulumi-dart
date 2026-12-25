import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_proxy_rule/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProxyRuleDataStack extends pulumi.Stack {
  AppwriteProxyRuleDataStack() {
    final api = appwrite.getProxyRuleOutput(
      appwrite.GetProxyRuleArgs(domain: "api.example.com".output()),
    );

    registerOutputs(<String, Object?>{
      'api_domain_status': api.apply((r) => r.status),
    });
  }
}
