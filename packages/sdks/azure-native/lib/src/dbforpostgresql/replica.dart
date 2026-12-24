// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Replica properties of a server.
class const Replica({
  /// Type of operation to apply on the read replica. This property is write only. Standalone means that the read replica will be promoted to a standalone server, and will become a completely independent entity from the replication set. Switchover means that the read replica will roles with the primary server.
  final pulumi.Input<dynamic>? promoteMode,

  /// Data synchronization option to use when processing the operation specified in the promoteMode property. This property is write only.
  final pulumi.Input<dynamic>? promoteOption,

  /// Role of the server in a replication set.
  final pulumi.Input<dynamic>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'promoteMode': ?promoteMode,
      'promoteOption': ?promoteOption,
      'role': ?role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      promoteMode: pulumi.decodeOptionalInput(
        map['promoteMode'],
        (value) => value,
      ),
      promoteOption: pulumi.decodeOptionalInput(
        map['promoteOption'],
        (value) => value,
      ),
      role: pulumi.decodeOptionalInput(map['role'], (value) => value),
    );
  }
}
