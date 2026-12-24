// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigLinuxNodeConfigSwapConfigDedicatedLocalSsdProfile({
  /// The number of physical local NVMe SSD disks to attach.
  required final pulumi.Input<int> diskCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskCount': diskCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskCount: pulumi.decodeInput(map['diskCount'], pulumi.decodeInt),
    );
  }
}
