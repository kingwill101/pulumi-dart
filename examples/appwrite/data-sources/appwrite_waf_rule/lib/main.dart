import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_waf_rule/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteWafRuleDataStack extends pulumi.Stack {
  AppwriteWafRuleDataStack() {
    final loginLimit = appwrite.getWafRuleOutput(
      appwrite.GetWafRuleArgs(id: "login-rate-limit".output()),
    );

    registerOutputs(<String, Object?>{
      'login_limit_per_minute': loginLimit.apply((r) => r.limit),
    });
  }
}
