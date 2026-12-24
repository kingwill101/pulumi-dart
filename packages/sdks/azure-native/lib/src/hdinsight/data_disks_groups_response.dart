// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The data disks groups for the role.
class const DataDisksGroupsResponse({
  /// ReadOnly. The DiskSize in GB. Do not set this value.
  required final pulumi.Input<int> diskSizeGB,

  /// The number of disks per node.
  final pulumi.Input<int?>? disksPerNode,

  /// ReadOnly. The storage account type. Do not set this value.
  required final pulumi.Input<String> storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskSizeGB': diskSizeGB,
      'disksPerNode': ?disksPerNode,
      'storageAccountType': storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGB: pulumi.decodeInput(map['diskSizeGB'], pulumi.decodeInt),
      disksPerNode: pulumi.decodeOptionalInput(
        map['disksPerNode'],
        pulumi.decodeInt,
      ),
      storageAccountType: pulumi.decodeInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}
