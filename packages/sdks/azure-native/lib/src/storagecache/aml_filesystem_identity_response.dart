// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_identities_response_user_assigned_identities.dart';

/// Managed Identity properties.
class const AmlFilesystemIdentityResponse({
  /// The principal ID for the user-assigned identity of the resource.
  required final pulumi.Input<String> principalId,

  /// The tenant ID associated with the resource.
  required final pulumi.Input<String> tenantId,

  /// The type of identity used for the resource.
  final pulumi.Input<String?>? type,

  /// A dictionary where each key is a user assigned identity resource ID, and each key's value is an empty dictionary.
  final pulumi.Input<
    Map<String, UserAssignedIdentitiesResponseUserAssignedIdentities>?
  >?
  userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': ?type,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, UserAssignedIdentitiesResponseUserAssignedIdentities>,
            Map<String, Map<String, dynamic>>
          >(
            userAssignedIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  UserAssignedIdentitiesResponseUserAssignedIdentities,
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
          UserAssignedIdentitiesResponseUserAssignedIdentities.fromMap,
        ),
      ),
    );
  }
}
