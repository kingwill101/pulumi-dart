// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_workforce_pool_provider_scim_tenant_workforce_pool_provider_scim_tenant_args_doc}
/// The set of arguments for WorkforcePoolProviderScimTenant.
/// {@endtemplate}
/// {@macro pulumi_iam_workforce_pool_provider_scim_tenant_workforce_pool_provider_scim_tenant_args_doc}
class const WorkforcePoolProviderScimTenantArgs({
  /// Maps BYOID claims to SCIM claims. This is a required field for new SCIM Tenants being created.
  required final pulumi.Input<Map<String, String>> claimMapping,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A user-specified description of the provider. Cannot exceed 256 characters.
  final pulumi.Input<String?>? description,

  /// A user-specified display name for the scim tenant. Cannot exceed 32 characters.
  final pulumi.Input<String?>? displayName,

  /// Deletes the SCIM tenant immediately. This operation cannot be undone.
  final pulumi.Input<bool?>? hardDelete,

  /// The location for the resource.
  required final pulumi.Input<String> location,

  /// The ID of the provider.
  required final pulumi.Input<String> providerId,

  /// The ID to use for the SCIM tenant, which becomes the final component of the resource name. This value must be 4-32 characters, and may contain the characters [a-z0-9-].
  required final pulumi.Input<String> scimTenantId,

  /// The ID of the workforce pool.
  required final pulumi.Input<String> workforcePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claimMapping': claimMapping,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'hardDelete': ?hardDelete,
      'location': location,
      'providerId': providerId,
      'scimTenantId': scimTenantId,
      'workforcePoolId': workforcePoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimMapping: pulumi.decodeInput(
        map['claimMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hardDelete: pulumi.decodeOptionalInput(
        map['hardDelete'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      providerId: pulumi.decodeInput(map['providerId'], pulumi.decodeString),
      scimTenantId: pulumi.decodeInput(
        map['scimTenantId'],
        pulumi.decodeString,
      ),
      workforcePoolId: pulumi.decodeInput(
        map['workforcePoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
