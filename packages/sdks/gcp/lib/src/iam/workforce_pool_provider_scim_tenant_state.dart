// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkforcePoolProviderScimTenant resources.
class const WorkforcePoolProviderScimTenantState({
  /// Represents the base URI as defined in [RFC 7644, Section
  /// 1.3](https://datatracker.ietf.org/doc/html/rfc7644#section-1.3). Clients
  /// must use this as the root address for managing resources under the tenant.
  /// Format:
  /// https://iamscim.googleapis.com/{version}/{tenant_id}/
  final pulumi.Input<String?>? baseUri,

  /// Maps BYOID claims to SCIM claims. This is a required field for new SCIM Tenants being created.
  final pulumi.Input<Map<String, String>?>? claimMapping,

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
  final pulumi.Input<String?>? location,

  /// Identifier. The resource name of the scim tenant.
  /// Format: `locations/{location}/workforcePools/{workforce_pool}/providers/{workforce_pool_provider}/scimTenants/{scim_tenant_id}
  final pulumi.Input<String?>? name,

  /// The ID of the provider.
  final pulumi.Input<String?>? providerId,

  /// The timestamp that represents the time when the SCIM tenant is purged.
  final pulumi.Input<String?>? purgeTime,

  /// The ID to use for the SCIM tenant, which becomes the final component of the resource name. This value must be 4-32 characters, and may contain the characters [a-z0-9-].
  final pulumi.Input<String?>? scimTenantId,

  /// Service Agent created by SCIM Tenant API. SCIM tokens created under
  /// this tenant will be attached to this service agent.
  final pulumi.Input<String?>? serviceAgent,

  /// The current state of the scim tenant.
  /// * ACTIVE: The scim tenant is active and may be used to validate authentication credentials.
  /// * DELETED: The scim tenant is soft-deleted. Soft-deleted scim tenants are permanently
  /// deleted after approximately 30 days.
  final pulumi.Input<String?>? state,

  /// The ID of the workforce pool.
  final pulumi.Input<String?>? workforcePoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseUri': ?baseUri,
      'claimMapping': ?claimMapping,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'hardDelete': ?hardDelete,
      'location': ?location,
      'name': ?name,
      'providerId': ?providerId,
      'purgeTime': ?purgeTime,
      'scimTenantId': ?scimTenantId,
      'serviceAgent': ?serviceAgent,
      'state': ?state,
      'workforcePoolId': ?workforcePoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseUri: pulumi.decodeOptionalInput(map['baseUri'], pulumi.decodeString),
      claimMapping: pulumi.decodeOptionalInput(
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      providerId: pulumi.decodeOptionalInput(
        map['providerId'],
        pulumi.decodeString,
      ),
      purgeTime: pulumi.decodeOptionalInput(
        map['purgeTime'],
        pulumi.decodeString,
      ),
      scimTenantId: pulumi.decodeOptionalInput(
        map['scimTenantId'],
        pulumi.decodeString,
      ),
      serviceAgent: pulumi.decodeOptionalInput(
        map['serviceAgent'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      workforcePoolId: pulumi.decodeOptionalInput(
        map['workforcePoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
