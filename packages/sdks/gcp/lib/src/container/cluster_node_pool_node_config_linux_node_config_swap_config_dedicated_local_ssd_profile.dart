// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile({
  /// The number of physical local NVMe SSD disks to attach.
  final pulumi.Input<int?>? diskCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskCount': ?diskCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskCount: pulumi.decodeOptionalInput(map['diskCount'], pulumi.decodeInt),
    );
  }
}
