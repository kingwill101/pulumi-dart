// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OpenZfsFileSystemRootVolumeConfigurationUserAndGroupQuota({
  /// ID of the user or group. Valid values between `0` and `2147483647`
  required final pulumi.Input<int> id,

  /// Amount of storage that the user or group can use in gibibytes (GiB). Valid values between `0` and `2147483647`
  required final pulumi.Input<int> storageCapacityQuotaGib,

  /// Value that specifies whether the quota applies to a user or group. Valid values are `USER` or `GROUP`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'storageCapacityQuotaGib': storageCapacityQuotaGib,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      storageCapacityQuotaGib: pulumi.decodeInput(
        map['storageCapacityQuotaGib'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
