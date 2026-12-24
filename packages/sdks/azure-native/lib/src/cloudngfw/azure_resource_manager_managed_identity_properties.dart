// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_manager_user_assigned_identity.dart';

/// The properties of the managed service identities assigned to this resource.
class const AzureResourceManagerManagedIdentityProperties({
  /// The type of managed identity assigned to this resource.
  required final pulumi.Input<dynamic> type,

  /// The identities assigned to this resource by the user.
  final pulumi.Input<Map<String, AzureResourceManagerUserAssignedIdentity>?>?
  userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'userAssignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, AzureResourceManagerUserAssignedIdentity>,
            Map<String, Map<String, dynamic>>
          >(
            userAssignedIdentities,
            (value) =>
                pulumi.Input.encodeMapValues<
                  AzureResourceManagerUserAssignedIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], (value) => value),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeObjectMap(
          value,
          AzureResourceManagerUserAssignedIdentity.fromMap,
        ),
      ),
    );
  }
}
