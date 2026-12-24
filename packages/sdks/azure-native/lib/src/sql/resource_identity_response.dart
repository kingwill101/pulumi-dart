// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_identity_response.dart';

/// Azure Active Directory identity configuration for a resource.
class const ResourceIdentityResponse({
  /// The Azure Active Directory principal id.
  required final pulumi.Input<String> principalId,

  /// The Azure Active Directory tenant id.
  required final pulumi.Input<String> tenantId,

  /// The identity type. Set this to 'SystemAssigned' in order to automatically create and assign an Azure Active Directory principal for the resource.
  final pulumi.Input<String?>? type,

  /// The resource ids of the user assigned identities to use
  final pulumi.Input<Map<String, UserIdentityResponse>?>?
  userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': ?type,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, UserIdentityResponse>,
            Map<String, Map<String, dynamic>>
          >(
            userAssignedIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  UserIdentityResponse,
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
        (value) => pulumi.decodeObjectMap(value, UserIdentityResponse.fromMap),
      ),
    );
  }
}
