// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// LUN to expose the Azure Managed Disk.
class const IscsiLunResponse({
  /// Specifies the Logical Unit Number of the iSCSI LUN.
  required final pulumi.Input<int> lun,

  /// Azure Resource ID of the Managed Disk.
  required final pulumi.Input<String> managedDiskAzureResourceId,

  /// User defined name for iSCSI LUN; example: "lun0"
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lun': lun,
      'managedDiskAzureResourceId': managedDiskAzureResourceId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lun: pulumi.decodeInput(map['lun'], pulumi.decodeInt),
      managedDiskAzureResourceId: pulumi.decodeInput(
        map['managedDiskAzureResourceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
