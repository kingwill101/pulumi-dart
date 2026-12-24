// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_identity_property_response.dart';

/// A class represent managed identities used for request and response
class const ManagedIdentityResponse({
  /// Get the principal id for the system assigned identity.
  /// Only be used in response.
  required final pulumi.Input<String> principalId,

  /// Get the tenant id for the system assigned identity.
  /// Only be used in response
  required final pulumi.Input<String> tenantId,

  /// Represents the identity type: systemAssigned, userAssigned, None
  final pulumi.Input<String?>? type,

  /// Get or set the user assigned identities
  final pulumi.Input<Map<String, UserAssignedIdentityPropertyResponse>?>?
  userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': ?type,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, UserAssignedIdentityPropertyResponse>,
            Map<String, Map<String, dynamic>>
          >(
            userAssignedIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  UserAssignedIdentityPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeObjectMap(
          value,
          UserAssignedIdentityPropertyResponse.fromMap,
        ),
      ),
    );
  }
}
