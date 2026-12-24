// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Current status on a group of nodes of the same vm size.
class const VirtualMachineNodesResponse({
  /// Number of nodes.
  final pulumi.Input<int?>? count,

  /// The VM size of the agents used to host this group of nodes.
  final pulumi.Input<String?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count, 'size': ?size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
    );
  }
}
