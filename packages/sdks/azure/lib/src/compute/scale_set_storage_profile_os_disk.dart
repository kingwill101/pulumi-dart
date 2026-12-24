// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetStorageProfileOsDisk({
  /// Specifies the caching requirements. Possible values include: `None` (default), `ReadOnly`, `ReadWrite`.
  final pulumi.Input<String?>? caching,

  /// Specifies how the virtual machine should be created. The only possible option is `FromImage`.
  required final pulumi.Input<String> createOption,

  /// Specifies the blob URI for user image. A virtual machine scale set creates an os disk in the same container as the user image.
  /// Updating the osDisk image causes the existing disk to be deleted and a new one created with the new image. If the VM scale set is in Manual upgrade mode then the virtual machines are not updated until they have manualUpgrade applied to them.
  /// When setting this field `osType` needs to be specified. Cannot be used when `vhdContainers`, `managedDiskType` or `storageProfileImageReference` are specified.
  final pulumi.Input<String?>? image,

  /// Specifies the type of managed disk to create. Value you must be either `Standard_LRS`, `StandardSSD_LRS` or `Premium_LRS`. Cannot be used when `vhdContainers` or `image` is specified.
  final pulumi.Input<String?>? managedDiskType,

  /// Specifies the disk name. Must be specified when using unmanaged disk ('managed_disk_type' property not set).
  final pulumi.Input<String?>? name,

  /// Specifies the operating system Type, valid values are windows, Linux.
  final pulumi.Input<String?>? osType,

  /// Specifies the VHD URI. Cannot be used when `image` or `managedDiskType` is specified.
  final pulumi.Input<List<String>?>? vhdContainers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caching': ?caching,
      'createOption': createOption,
      'image': ?image,
      'managedDiskType': ?managedDiskType,
      'name': ?name,
      'osType': ?osType,
      'vhdContainers': ?vhdContainers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caching: pulumi.decodeOptionalInput(map['caching'], pulumi.decodeString),
      createOption: pulumi.decodeInput(
        map['createOption'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      managedDiskType: pulumi.decodeOptionalInput(
        map['managedDiskType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptionalInput(map['osType'], pulumi.decodeString),
      vhdContainers: pulumi.decodeOptionalInput(
        map['vhdContainers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
