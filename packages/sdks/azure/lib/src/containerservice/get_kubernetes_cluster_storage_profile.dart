// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterStorageProfile({
  /// Is the Blob CSI driver enabled?
  required final pulumi.Input<bool> blobDriverEnabled,

  /// Is the Disk CSI driver enabled?
  required final pulumi.Input<bool> diskDriverEnabled,

  /// Is the File CSI driver enabled?
  required final pulumi.Input<bool> fileDriverEnabled,

  /// Is the Snapshot Controller enabled?
  required final pulumi.Input<bool> snapshotControllerEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobDriverEnabled': blobDriverEnabled,
      'diskDriverEnabled': diskDriverEnabled,
      'fileDriverEnabled': fileDriverEnabled,
      'snapshotControllerEnabled': snapshotControllerEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobDriverEnabled: pulumi.decodeInput(
        map['blobDriverEnabled'],
        pulumi.decodeBool,
      ),
      diskDriverEnabled: pulumi.decodeInput(
        map['diskDriverEnabled'],
        pulumi.decodeBool,
      ),
      fileDriverEnabled: pulumi.decodeInput(
        map['fileDriverEnabled'],
        pulumi.decodeBool,
      ),
      snapshotControllerEnabled: pulumi.decodeInput(
        map['snapshotControllerEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
