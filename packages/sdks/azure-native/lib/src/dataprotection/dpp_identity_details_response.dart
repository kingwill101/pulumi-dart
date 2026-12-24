// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_identity_response.dart';

/// Identity details
class const DppIdentityDetailsResponse({
  /// The object ID of the service principal object for the managed identity that is used to grant role-based access to an Azure resource.
  required final pulumi.Input<String> principalId,

  /// A Globally Unique Identifier (GUID) that represents the Azure AD tenant where the resource is now a member.
  required final pulumi.Input<String> tenantId,

  /// The identityType which can be either SystemAssigned, UserAssigned, 'SystemAssigned,UserAssigned' or None
  final pulumi.Input<String?>? type,

  /// Gets or sets the user assigned identities.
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
