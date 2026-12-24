// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodePoolNodeConfigEphemeralStorageLocalSsdConfig({
  /// Number of local SSDs to be utilized for GKE Data Cache. Uses NVMe interfaces.
  final pulumi.Input<int?>? dataCacheCount,

  /// Number of local SSDs to use to back ephemeral storage. Uses NVMe interfaces. Each local SSD must be 375 or 3000 GB in size, and all local SSDs must share the same size.
  required final pulumi.Input<int> localSsdCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCacheCount': ?dataCacheCount,
      'localSsdCount': localSsdCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCacheCount: pulumi.decodeOptionalInput(
        map['dataCacheCount'],
        pulumi.decodeInt,
      ),
      localSsdCount: pulumi.decodeInput(map['localSsdCount'], pulumi.decodeInt),
    );
  }
}
