import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/iam.dart' as pulumi_aws_iam;

/// Contains the AWS Role and Provider necessary to override the `[system:master]` entity ARN. This is an optional argument used when creating `Cluster`. Read more: https://docs.aws.amazon.com/eks/latest/userguide/add-user-role.html
///
/// Note: This option is only supported with Pulumi nodejs programs. Please use `ProviderCredentialOpts` as an alternative instead.
class const CreationRoleProvider({
  required final pulumi.Input<pulumi.ProviderResource> provider,
  required final pulumi.Input<pulumi_aws_iam.Role> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'provider': provider, 'role': role};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provider: pulumi.decodeInput(
        map['provider'],
        (value) => value as pulumi.ProviderResource,
      ),
      role: pulumi.decodeInput(
        map['role'],
        (value) => value as pulumi_aws_iam.Role,
      ),
    );
  }
}
