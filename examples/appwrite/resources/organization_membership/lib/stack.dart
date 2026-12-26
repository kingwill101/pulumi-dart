import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_organization_membership/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteOrganizationMembershipStack extends pulumi.Stack {
  AppwriteOrganizationMembershipStack() {
    final config = pulumi.Config('appwrite');

    final jane = appwrite.OrganizationMembership(
      'jane',
      args: appwrite.OrganizationMembershipArgs(
        userId: config.require('janeUserId').output(),
        roles: ["developer"].output(),
      ),
    );

    final finance = appwrite.OrganizationMembership(
      'finance',
      args: appwrite.OrganizationMembershipArgs(
        email: "finance@example.com".output(),
        name: "Finance".output(),
        roles: ["billing"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'janeId': jane.userId,
      'financeId': finance.userId,
    });
  }
}
