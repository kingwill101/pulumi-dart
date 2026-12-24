// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_workforce_pool_provider_scim_token_workforce_pool_provider_scim_token_args_doc}
/// The set of arguments for WorkforcePoolProviderScimToken.
/// {@endtemplate}
/// {@macro pulumi_iam_workforce_pool_provider_scim_token_workforce_pool_provider_scim_token_args_doc}
class const WorkforcePoolProviderScimTokenArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A user-specified display name for the scim token. Cannot exceed 32 characters.
  final pulumi.Input<String?>? displayName,

  /// The location for the resource.
  required final pulumi.Input<String> location,

  /// The ID of the Provider.
  required final pulumi.Input<String> providerId,

  /// The ID of the SCIM Tenant.
  required final pulumi.Input<String> scimTenantId,

  /// The ID to use for the SCIM Token, which becomes the final component of the resource name. This value should be 4-32 characters and follow the pattern: `(a-z)`.
  required final pulumi.Input<String> scimTokenId,

  /// The ID of the Workforce Pool.
  required final pulumi.Input<String> workforcePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'location': location,
      'providerId': providerId,
      'scimTenantId': scimTenantId,
      'scimTokenId': scimTokenId,
      'workforcePoolId': workforcePoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      providerId: pulumi.decodeInput(map['providerId'], pulumi.decodeString),
      scimTenantId: pulumi.decodeInput(
        map['scimTenantId'],
        pulumi.decodeString,
      ),
      scimTokenId: pulumi.decodeInput(map['scimTokenId'], pulumi.decodeString),
      workforcePoolId: pulumi.decodeInput(
        map['workforcePoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
