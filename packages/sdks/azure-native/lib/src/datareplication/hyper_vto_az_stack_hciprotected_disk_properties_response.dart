// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HyperVToAzStackHCI protected disk properties.
class const HyperVToAzStackHCIProtectedDiskPropertiesResponse({
  /// Gets or sets the disk capacity in bytes.
  required final pulumi.Input<double> capacityInBytes,

  /// Gets or sets the disk type.
  required final pulumi.Input<String> diskType,

  /// Gets or sets a value indicating whether dynamic sizing is enabled on the virtual hard
  /// disk.
  required final pulumi.Input<bool> isDynamic,

  /// Gets or sets a value indicating whether the disk is the OS disk.
  required final pulumi.Input<bool> isOsDisk,

  /// Gets or sets the failover clone disk.
  required final pulumi.Input<String> migrateDiskName,

  /// Gets or sets the seed disk name.
  required final pulumi.Input<String> seedDiskName,

  /// Gets or sets the source disk Id.
  required final pulumi.Input<String> sourceDiskId,

  /// Gets or sets the source disk Name.
  required final pulumi.Input<String> sourceDiskName,

  /// Gets or sets the ARM Id of the storage container.
  required final pulumi.Input<String> storageContainerId,

  /// Gets or sets the local path of the storage container.
  required final pulumi.Input<String> storageContainerLocalPath,

  /// Gets or sets the test failover clone disk.
  required final pulumi.Input<String> testMigrateDiskName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityInBytes': capacityInBytes,
      'diskType': diskType,
      'isDynamic': isDynamic,
      'isOsDisk': isOsDisk,
      'migrateDiskName': migrateDiskName,
      'seedDiskName': seedDiskName,
      'sourceDiskId': sourceDiskId,
      'sourceDiskName': sourceDiskName,
      'storageContainerId': storageContainerId,
      'storageContainerLocalPath': storageContainerLocalPath,
      'testMigrateDiskName': testMigrateDiskName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityInBytes: pulumi.decodeInput(
        map['capacityInBytes'],
        pulumi.decodeNumber,
      ),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      isDynamic: pulumi.decodeInput(map['isDynamic'], pulumi.decodeBool),
      isOsDisk: pulumi.decodeInput(map['isOsDisk'], pulumi.decodeBool),
      migrateDiskName: pulumi.decodeInput(
        map['migrateDiskName'],
        pulumi.decodeString,
      ),
      seedDiskName: pulumi.decodeInput(
        map['seedDiskName'],
        pulumi.decodeString,
      ),
      sourceDiskId: pulumi.decodeInput(
        map['sourceDiskId'],
        pulumi.decodeString,
      ),
      sourceDiskName: pulumi.decodeInput(
        map['sourceDiskName'],
        pulumi.decodeString,
      ),
      storageContainerId: pulumi.decodeInput(
        map['storageContainerId'],
        pulumi.decodeString,
      ),
      storageContainerLocalPath: pulumi.decodeInput(
        map['storageContainerLocalPath'],
        pulumi.decodeString,
      ),
      testMigrateDiskName: pulumi.decodeInput(
        map['testMigrateDiskName'],
        pulumi.decodeString,
      ),
    );
  }
}
