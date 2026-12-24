// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigEphemeralStorageConfig({
  /// Number of local SSDs to use to back ephemeral storage. Uses NVMe interfaces. Each local SSD must be 375 or 3000 GB in size, and all local SSDs must share the same size.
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
