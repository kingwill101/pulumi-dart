// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMasterInstanceFleetInstanceTypeConfigEbsConfig({
  /// Number of I/O operations per second (IOPS) that the volume supports.
  final pulumi.Input<int?>? iops,

  /// Volume size, in gibibytes (GiB).
  required final pulumi.Input<int> size,

  /// Volume type. Valid options are `gp3`, `gp2`, `io1`, `io2`, `standard`, `st1` and `sc1`. See [EBS Volume Types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/EBSVolumeTypes.html).
  required final pulumi.Input<String> type,

  /// Number of EBS volumes with this configuration to attach to each EC2 instance in the instance group (default is 1).
  final pulumi.Input<int?>? volumesPerInstance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iops': ?iops,
      'size': size,
      'type': type,
      'volumesPerInstance': ?volumesPerInstance,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      volumesPerInstance: pulumi.decodeOptionalInput(
        map['volumesPerInstance'],
        pulumi.decodeInt,
      ),
    );
  }
}
