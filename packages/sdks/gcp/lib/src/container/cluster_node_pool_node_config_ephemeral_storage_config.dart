// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeConfigEphemeralStorageConfig({
  /// Number of local SSDs to use to back ephemeral storage. Uses NVMe interfaces. Each local SSD is 375 GB in size. If zero, it means to disable using local SSDs as ephemeral storage.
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
