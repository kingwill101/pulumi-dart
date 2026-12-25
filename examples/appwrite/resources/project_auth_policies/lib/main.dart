import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_auth_policies/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectAuthPoliciesStack extends pulumi.Stack {
  AppwriteProjectAuthPoliciesStack() {
    final example = appwrite.ProjectAuthPolicies(
      'example',
      args: appwrite.ProjectAuthPoliciesArgs(
        passwordDictionary: true.output(),
        passwordHistory: 5.output(),
        passwordPersonalData: true.output(),
        passwordStrength: appwrite.ProjectAuthPoliciesPasswordStrength(
          min: 12.output(),
          uppercase: true.output(),
          number: true.output(),
        ).output(),
        sessionDuration: 86400.output(),
        sessionLimit: 5.output(),
        mfaFactors: appwrite.ProjectAuthPoliciesMfaFactors(
          phone: false.output(),
        ).output(),
        passwordRotation: appwrite.ProjectAuthPoliciesPasswordRotation(
          enabled: true.output(),
          maxAge: 7776000.output(),
        ).output(),
        denyDisposableEmail: true.output(),
        denyRealtimeGuests: true.output(),
        passkeyRpId: "example.com".output(),
      ),
    );

    registerOutputs(<String, Object?>{'exampleId': example.projectId});
  }
}
