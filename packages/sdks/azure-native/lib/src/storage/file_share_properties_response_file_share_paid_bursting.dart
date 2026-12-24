// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// File Share Paid Bursting properties.
class const FileSharePropertiesResponseFileSharePaidBursting({
  /// Indicates whether paid bursting is enabled for the share. This property is only for file shares created under Files Provisioned v1 SSD account type.
  final pulumi.Input<bool?>? paidBurstingEnabled,

  /// The maximum paid bursting bandwidth for the share, in mebibytes per second. This property is only for file shares created under Files Provisioned v1 SSD account type. The maximum allowed value is 10340 which is the maximum allowed bandwidth for a share.
  final pulumi.Input<int?>? paidBurstingMaxBandwidthMibps,

  /// The maximum paid bursting IOPS for the share. This property is only for file shares created under Files Provisioned v1 SSD account type. The maximum allowed value is 102400 which is the maximum allowed IOPS for a share.
  final pulumi.Input<int?>? paidBurstingMaxIops,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'paidBurstingEnabled': ?paidBurstingEnabled,
      'paidBurstingMaxBandwidthMibps': ?paidBurstingMaxBandwidthMibps,
      'paidBurstingMaxIops': ?paidBurstingMaxIops,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      paidBurstingEnabled: pulumi.decodeOptionalInput(
        map['paidBurstingEnabled'],
        pulumi.decodeBool,
      ),
      paidBurstingMaxBandwidthMibps: pulumi.decodeOptionalInput(
        map['paidBurstingMaxBandwidthMibps'],
        pulumi.decodeInt,
      ),
      paidBurstingMaxIops: pulumi.decodeOptionalInput(
        map['paidBurstingMaxIops'],
        pulumi.decodeInt,
      ),
    );
  }
}
