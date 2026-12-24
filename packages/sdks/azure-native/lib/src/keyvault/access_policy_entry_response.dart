// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'permissions_response.dart';

/// An identity that have access to the key vault. All identities in the array must use the same tenant ID as the key vault's tenant ID.
class const AccessPolicyEntryResponse({
  /// Application ID of the client making request on behalf of a principal
  final pulumi.Input<String?>? applicationId,

  /// The object ID of a user, service principal or security group in the Azure Active Directory tenant for the vault. The object ID must be unique for the list of access policies.
  required final pulumi.Input<String> objectId,

  /// Permissions the identity has for keys, secrets and certificates.
  required final pulumi.Input<PermissionsResponse> permissions,

  /// The Azure Active Directory tenant ID that should be used for authenticating requests to the key vault.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'objectId': objectId,
      'permissions':
          pulumi.Input.mapInputValue<PermissionsResponse, Map<String, dynamic>>(
            permissions,
            (value) => value.toMap(),
          ),
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      permissions: pulumi.decodeObjectInput(
        map['permissions'],
        PermissionsResponse.fromMap,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
