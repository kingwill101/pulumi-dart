// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AzureDisk represents an Azure Data Disk mount on the host and bind mount to the pod.
class const AzureDiskVolumeSourcePatch({
  /// cachingMode is the Host Caching mode: None, Read Only, Read Write.
  final pulumi.Input<String?>? cachingMode,

  /// diskName is the Name of the data disk in the blob storage
  final pulumi.Input<String?>? diskName,

  /// diskURI is the URI of data disk in the blob storage
  final pulumi.Input<String?>? diskURI,

  /// fsType is Filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified.
  final pulumi.Input<String?>? fsType,

  /// kind expected values are Shared: multiple blob disks per storage account  Dedicated: single blob disk per storage account  Managed: azure managed data disk (only in managed availability set). defaults to shared
  final pulumi.Input<String?>? kind,

  /// readOnly Defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
  final pulumi.Input<bool?>? readOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cachingMode': ?cachingMode,
      'diskName': ?diskName,
      'diskURI': ?diskURI,
      'fsType': ?fsType,
      'kind': ?kind,
      'readOnly': ?readOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cachingMode: pulumi.decodeOptionalInput(
        map['cachingMode'],
        pulumi.decodeString,
      ),
      diskName: pulumi.decodeOptionalInput(
        map['diskName'],
        pulumi.decodeString,
      ),
      diskURI: pulumi.decodeOptionalInput(map['diskURI'], pulumi.decodeString),
      fsType: pulumi.decodeOptionalInput(map['fsType'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
    );
  }
}
