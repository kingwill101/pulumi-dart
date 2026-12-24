// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_managed_identity_response.dart';

/// Managed identity properties retrieved from ARM request headers.
class const ManagedIdentityPropertiesResponse({
  /// Principal Id of system-assigned managed identity.
  final pulumi.Input<String?>? principalId,

  /// Tenant Id of system-assigned managed identity.
  final pulumi.Input<String?>? tenantId,

  /// Type of the managed identity
  final pulumi.Input<String?>? type,

  /// Properties of user-assigned managed identities
  final pulumi.Input<Map<String, UserAssignedManagedIdentityResponse>?>?
  userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': ?principalId,
      'tenantId': ?tenantId,
      'type': ?type,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, UserAssignedManagedIdentityResponse>,
            Map<String, Map<String, dynamic>>
          >(
            userAssignedIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  UserAssignedManagedIdentityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeOptionalInput(
        map['principalId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeObjectMap(
          value,
          UserAssignedManagedIdentityResponse.fromMap,
        ),
      ),
    );
  }
}
