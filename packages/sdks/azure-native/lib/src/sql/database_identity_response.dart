// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_user_identity_response.dart';

/// Azure Active Directory identity configuration for a resource.
class const DatabaseIdentityResponse({
  /// The Azure Active Directory tenant id.
  required final pulumi.Input<String> tenantId,

  /// The identity type
  final pulumi.Input<String?>? type,

  /// The resource ids of the user assigned identities to use
  final pulumi.Input<Map<String, DatabaseUserIdentityResponse>?>?
  userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tenantId': tenantId,
      'type': ?type,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, DatabaseUserIdentityResponse>,
            Map<String, Map<String, dynamic>>
          >(
            userAssignedIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  DatabaseUserIdentityResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) =>
            pulumi.decodeObjectMap(value, DatabaseUserIdentityResponse.fromMap),
      ),
    );
  }
}
