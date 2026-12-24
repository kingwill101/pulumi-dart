// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlobalReplicationGroupGlobalNodeGroup({
  /// The ID of the global node group.
  final pulumi.Input<String?>? globalNodeGroupId,

  /// The keyspace for this node group.
  final pulumi.Input<String?>? slots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalNodeGroupId': ?globalNodeGroupId,
      'slots': ?slots,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalNodeGroupId: pulumi.decodeOptionalInput(
        map['globalNodeGroupId'],
        pulumi.decodeString,
      ),
      slots: pulumi.decodeOptionalInput(map['slots'], pulumi.decodeString),
    );
  }
}
