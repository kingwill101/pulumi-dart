// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// StorageProfile of edge machine.
class const StorageProfileResponse({
  /// Number of storage disks in the device with $CanPool as true.
  required final pulumi.Input<double> poolableDisksCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'poolableDisksCount': poolableDisksCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      poolableDisksCount: pulumi.decodeInput(
        map['poolableDisksCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
