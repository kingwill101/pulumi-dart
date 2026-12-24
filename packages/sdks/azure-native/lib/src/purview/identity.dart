// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Managed Identity of the resource
class const Identity({
  /// Identity Type
  final pulumi.Input<dynamic>? type,

  /// User Assigned Identities
  final pulumi.Input<List<String>?>? userAssignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?type,
      'userAssignedIdentities': ?userAssignedIdentities,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      userAssignedIdentities: pulumi.decodeOptionalInput(
        map['userAssignedIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
