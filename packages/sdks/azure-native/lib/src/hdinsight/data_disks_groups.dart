// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The data disks groups for the role.
class const DataDisksGroups({
  /// The number of disks per node.
  final pulumi.Input<int?>? disksPerNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'disksPerNode': ?disksPerNode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disksPerNode: pulumi.decodeOptionalInput(
        map['disksPerNode'],
        pulumi.decodeInt,
      ),
    );
  }
}
