// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a vSphere volume resource.
class const VsphereVirtualDiskVolumeSourcePatch({
  /// fsType is filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified.
  final pulumi.Input<String?>? fsType,

  /// storagePolicyID is the storage Policy Based Management (SPBM) profile ID associated with the StoragePolicyName.
  final pulumi.Input<String?>? storagePolicyID,

  /// storagePolicyName is the storage Policy Based Management (SPBM) profile name.
  final pulumi.Input<String?>? storagePolicyName,

  /// volumePath is the path that identifies vSphere volume vmdk
  final pulumi.Input<String?>? volumePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fsType': ?fsType,
      'storagePolicyID': ?storagePolicyID,
      'storagePolicyName': ?storagePolicyName,
      'volumePath': ?volumePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fsType: pulumi.decodeOptionalInput(map['fsType'], pulumi.decodeString),
      storagePolicyID: pulumi.decodeOptionalInput(
        map['storagePolicyID'],
        pulumi.decodeString,
      ),
      storagePolicyName: pulumi.decodeOptionalInput(
        map['storagePolicyName'],
        pulumi.decodeString,
      ),
      volumePath: pulumi.decodeOptionalInput(
        map['volumePath'],
        pulumi.decodeString,
      ),
    );
  }
}
