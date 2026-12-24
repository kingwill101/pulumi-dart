// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the dependency override of the move resource.
class const MoveResourceDependencyOverrideResponse({
  /// Gets or sets the ARM ID of the dependent resource.
  final pulumi.Input<String?>? id,

  /// Gets or sets the resource ARM id of either the MoveResource or the resource ARM ID of
  /// the dependent resource.
  final pulumi.Input<String?>? targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'targetId': ?targetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      targetId: pulumi.decodeOptionalInput(
        map['targetId'],
        pulumi.decodeString,
      ),
    );
  }
}
