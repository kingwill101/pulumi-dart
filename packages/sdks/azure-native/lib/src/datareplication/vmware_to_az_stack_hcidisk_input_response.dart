// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMwareToAzStack disk input.
class const VMwareToAzStackHCIDiskInputResponse({
  /// Gets or sets the type of the virtual hard disk, vhd or vhdx.
  required final pulumi.Input<String> diskFileFormat,

  /// Gets or sets the disk Id.
  required final pulumi.Input<String> diskId,

  /// Gets or sets the disk size in GB.
  required final pulumi.Input<double> diskSizeGB,

  /// Gets or sets a value indicating whether dynamic sizing is enabled on the virtual hard
  /// disk.
  final pulumi.Input<bool?>? isDynamic,

  /// Gets or sets a value indicating whether disk is os disk.
  required final pulumi.Input<bool> isOsDisk,

  /// Gets or sets the target storage account ARM Id.
  final pulumi.Input<String?>? storageContainerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskFileFormat': diskFileFormat,
      'diskId': diskId,
      'diskSizeGB': diskSizeGB,
      'isDynamic': ?isDynamic,
      'isOsDisk': isOsDisk,
      'storageContainerId': ?storageContainerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskFileFormat: pulumi.decodeInput(
        map['diskFileFormat'],
        pulumi.decodeString,
      ),
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
      diskSizeGB: pulumi.decodeInput(map['diskSizeGB'], pulumi.decodeNumber),
      isDynamic: pulumi.decodeOptionalInput(
        map['isDynamic'],
        pulumi.decodeBool,
      ),
      isOsDisk: pulumi.decodeInput(map['isOsDisk'], pulumi.decodeBool),
      storageContainerId: pulumi.decodeOptionalInput(
        map['storageContainerId'],
        pulumi.decodeString,
      ),
    );
  }
}
