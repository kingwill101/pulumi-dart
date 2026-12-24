// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the spec of disk options.
class const GoogleCloudAiplatformV1beta1DiskSpecResponse({
  /// Size in GB of the boot disk (default is 100GB).
  required final pulumi.Input<int> bootDiskSizeGb,

  /// Type of the boot disk (default is "pd-ssd"). Valid values: "pd-ssd" (Persistent Disk Solid State Drive) or "pd-standard" (Persistent Disk Hard Disk Drive).
  required final pulumi.Input<String> bootDiskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDiskSizeGb': bootDiskSizeGb,
      'bootDiskType': bootDiskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootDiskSizeGb: pulumi.decodeInput(
        map['bootDiskSizeGb'],
        pulumi.decodeInt,
      ),
      bootDiskType: pulumi.decodeInput(
        map['bootDiskType'],
        pulumi.decodeString,
      ),
    );
  }
}
