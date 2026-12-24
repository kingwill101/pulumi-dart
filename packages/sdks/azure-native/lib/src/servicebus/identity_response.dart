// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_identity_response.dart';

/// Properties to configure User Assigned Identities for Bring your Own Keys
class const IdentityResponse({
  /// ObjectId from the KeyVault
  required final pulumi.Input<String> principalId,

  /// TenantId from the KeyVault
  required final pulumi.Input<String> tenantId,

  /// Type of managed service identity.
  final pulumi.Input<String?>? type,

  /// Properties for User Assigned Identities
  final pulumi.Input<Map<String, UserAssignedIdentityResponse>?>?
  userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': ?type,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, UserAssignedIdentityResponse>,
            Map<String, Map<String, dynamic>>
          >(
            userAssignedIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  UserAssignedIdentityResponse,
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
        (value) =>
            pulumi.decodeObjectMap(value, UserAssignedIdentityResponse.fromMap),
      ),
    );
  }
}
