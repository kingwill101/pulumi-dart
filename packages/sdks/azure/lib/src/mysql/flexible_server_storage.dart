// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleServerStorage({
  /// Should Storage Auto Grow be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? autoGrowEnabled,

  /// Should IOPS be scaled automatically? If `true`, `iops` can not be set. Defaults to `false`.
  final pulumi.Input<bool?>? ioScalingEnabled,

  /// The storage IOPS for the MySQL Flexible Server. Possible values are between `360` and `20000`.
  final pulumi.Input<int?>? iops,

  /// Should Storage Log On Disk be enabled? Defaults to `false`.
  final pulumi.Input<bool?>? logOnDiskEnabled,

  /// The max storage allowed for the MySQL Flexible Server. Possible values are between `20` and `16384`.
  ///
  /// &gt; **Note:** Decreasing `sizeGb` forces a new resource to be created.
  final pulumi.Input<int?>? sizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoGrowEnabled': ?autoGrowEnabled,
      'ioScalingEnabled': ?ioScalingEnabled,
      'iops': ?iops,
      'logOnDiskEnabled': ?logOnDiskEnabled,
      'sizeGb': ?sizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoGrowEnabled: pulumi.decodeOptionalInput(
        map['autoGrowEnabled'],
        pulumi.decodeBool,
      ),
      ioScalingEnabled: pulumi.decodeOptionalInput(
        map['ioScalingEnabled'],
        pulumi.decodeBool,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      logOnDiskEnabled: pulumi.decodeOptionalInput(
        map['logOnDiskEnabled'],
        pulumi.decodeBool,
      ),
      sizeGb: pulumi.decodeOptionalInput(map['sizeGb'], pulumi.decodeInt),
    );
  }
}
