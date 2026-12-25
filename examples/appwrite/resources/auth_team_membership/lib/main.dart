import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_auth_team_membership/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteAuthTeamMembershipStack extends pulumi.Stack {
  AppwriteAuthTeamMembershipStack() {
    final engineering = appwrite.AuthTeam(
      'engineering',
      args: appwrite.AuthTeamArgs(name: "Engineering".output()),
    );

    final jane = appwrite.AuthUser(
      'jane',
      args: appwrite.AuthUserArgs(
        name: "Jane Doe".output(),
        email: "jane@example.com".output(),
      ),
    );

    final janeAuthTeamMembership = appwrite.AuthTeamMembership(
      'jane',
      args: appwrite.AuthTeamMembershipArgs(
        teamId: engineering.authTeamId,
        userId: jane.authUserId,
        roles: ["owner", "developer"].output(),
      ),
    );

    final contractor = appwrite.AuthTeamMembership(
      'contractor',
      args: appwrite.AuthTeamMembershipArgs(
        teamId: engineering.authTeamId,
        email: "contractor@example.com".output(),
        name: "Contractor".output(),
        roles: ["developer"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'engineeringId': engineering.authTeamId,
      'janeId': jane.authUserId,
      'janeAuthTeamMembershipId': janeAuthTeamMembership.teamId,
      'contractorId': contractor.teamId,
    });
  }
}
