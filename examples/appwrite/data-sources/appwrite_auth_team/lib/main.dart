import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_auth_team/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteAuthTeamDataStack extends pulumi.Stack {
  AppwriteAuthTeamDataStack() {
    final engineers = appwrite.getAuthTeamOutput(
      appwrite.GetAuthTeamArgs(id: "engineers".output()),
    );

    registerOutputs(<String, Object?>{
      'team_name': engineers.apply((r) => r.name),
    });
  }
}
