// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigLocalNvmeSsdBlockConfig({
  /// Number of raw-block local NVMe SSD disks to be attached to the node. Each local SSD is 375 GB in size.
  required final pulumi.Input<int> localSsdCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'localSsdCount': localSsdCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localSsdCount: pulumi.decodeInput(map['localSsdCount'], pulumi.decodeInt),
    );
  }
}
