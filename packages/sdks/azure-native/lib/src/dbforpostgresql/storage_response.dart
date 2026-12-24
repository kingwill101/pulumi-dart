// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage properties of a server.
class const StorageResponse({
  /// Flag to enable or disable the automatic growth of storage size of a server when available space is nearing zero and conditions allow for automatically growing storage size.
  final pulumi.Input<String?>? autoGrow,

  /// Maximum IOPS supported for storage. Required when type of storage is PremiumV2_LRS or UltraSSD_LRS.
  final pulumi.Input<int?>? iops,

  /// Size of storage assigned to a server.
  final pulumi.Input<int?>? storageSizeGB,

  /// Maximum throughput supported for storage. Required when type of storage is PremiumV2_LRS or UltraSSD_LRS.
  final pulumi.Input<int?>? throughput,

  /// Storage tier of a server.
  final pulumi.Input<String?>? tier,

  /// Type of storage assigned to a server. Allowed values are Premium_LRS, PremiumV2_LRS, or UltraSSD_LRS. If not specified, it defaults to Premium_LRS.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoGrow': ?autoGrow,
      'iops': ?iops,
      'storageSizeGB': ?storageSizeGB,
      'throughput': ?throughput,
      'tier': ?tier,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoGrow: pulumi.decodeOptionalInput(
        map['autoGrow'],
        pulumi.decodeString,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      storageSizeGB: pulumi.decodeOptionalInput(
        map['storageSizeGB'],
        pulumi.decodeInt,
      ),
      throughput: pulumi.decodeOptionalInput(
        map['throughput'],
        pulumi.decodeInt,
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
