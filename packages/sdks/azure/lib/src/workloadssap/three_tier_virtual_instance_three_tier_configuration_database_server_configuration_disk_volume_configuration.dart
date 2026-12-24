// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThreeTierVirtualInstanceThreeTierConfigurationDatabaseServerConfigurationDiskVolumeConfiguration({
  /// The total number of disks required for the concerned volume. Possible values are at least `1`. Changing this forces a new resource to be created.
  required final pulumi.Input<int> numberOfDisks,

  /// The size of the Disk in GB. Changing this forces a new resource to be created.
  required final pulumi.Input<int> sizeInGb,

  /// The name of the Disk SKU. Possible values are `Premium_LRS`, `PremiumV2_LRS`, `Premium_ZRS`, `Standard_LRS`, `StandardSSD_LRS`, `StandardSSD_ZRS` and `UltraSSD_LRS`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> skuName,

  /// Specifies the volumn name of the database disk. Possible values are `backup`, `hana/data`, `hana/log`, `hana/shared`, `os` and `usr/sap`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numberOfDisks': numberOfDisks,
      'sizeInGb': sizeInGb,
      'skuName': skuName,
      'volumeName': volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numberOfDisks: pulumi.decodeInput(map['numberOfDisks'], pulumi.decodeInt),
      sizeInGb: pulumi.decodeInput(map['sizeInGb'], pulumi.decodeInt),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      volumeName: pulumi.decodeInput(map['volumeName'], pulumi.decodeString),
    );
  }
}
