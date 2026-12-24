// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceGroupEbsConfig({
  /// The number of I/O operations per second (IOPS) that the volume supports.
  final pulumi.Input<int?>? iops,

  /// The volume size, in gibibytes (GiB). This can be a number from 1 - 1024. If the volume type is EBS-optimized, the minimum value is 10.
  required final pulumi.Input<int> size,

  /// The volume type. Valid options are 'gp2', 'io1' and 'standard'.
  required final pulumi.Input<String> type,

  /// The number of EBS Volumes to attach per instance.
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
