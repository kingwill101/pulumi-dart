// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Msi identity details of the resource
class ResourceIdentity {
  /// Identity type
  final pulumi.Input<String?>? type;

  /// User Assigned Identities
  final pulumi.Input<List<String>?>? userAssignedIdentities;

  /// Creates a new [ResourceIdentity].
  /// [type] Identity type
  /// [userAssignedIdentities] User Assigned Identities
  new({pulumi.Input<String?>? type, this.userAssignedIdentities})
    : type = type ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?type,
      'userAssignedIdentities': ?userAssignedIdentities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
