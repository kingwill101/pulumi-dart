// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_identity_properties.dart';

/// User assigned managed identity details
class const UserAssignedManagedIdentityDetails({
  /// The ARM id of the assigned identity.
  final pulumi.Input<String?>? identityArmId,

  /// The name of the assigned identity.
  final pulumi.Input<String?>? identityName,

  /// User assigned managed identity properties
  final pulumi.Input<UserAssignedIdentityProperties?>?
  userAssignedIdentityProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityArmId': ?identityArmId,
      'identityName': ?identityName,
      'userAssignedIdentityProperties':
          ?pulumi.Input.mapOptionalInputValue<
            UserAssignedIdentityProperties,
            Map<String, dynamic>
          >(userAssignedIdentityProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityArmId: pulumi.decodeOptionalInput(
        map['identityArmId'],
        pulumi.decodeString,
      ),
      identityName: pulumi.decodeOptionalInput(
        map['identityName'],
        pulumi.decodeString,
      ),
      userAssignedIdentityProperties: pulumi.decodeOptionalObjectInput(
        map['userAssignedIdentityProperties'],
        UserAssignedIdentityProperties.fromMap,
      ),
    );
  }
}
