// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFlexibleServerStorage({
  /// Is Storage Auto Grow enabled?
  required final pulumi.Input<bool> autoGrowEnabled,

  /// Should IOPS be scaled automatically?
  required final pulumi.Input<bool> ioScalingEnabled,

  /// The storage IOPS of the MySQL Flexible Server.
  required final pulumi.Input<int> iops,

  /// The max storage allowed for the MySQL Flexible Server.
  required final pulumi.Input<int> sizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoGrowEnabled': autoGrowEnabled,
      'ioScalingEnabled': ioScalingEnabled,
      'iops': iops,
      'sizeGb': sizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoGrowEnabled: pulumi.decodeInput(
        map['autoGrowEnabled'],
        pulumi.decodeBool,
      ),
      ioScalingEnabled: pulumi.decodeInput(
        map['ioScalingEnabled'],
        pulumi.decodeBool,
      ),
      iops: pulumi.decodeInput(map['iops'], pulumi.decodeInt),
      sizeGb: pulumi.decodeInput(map['sizeGb'], pulumi.decodeInt),
    );
  }
}
