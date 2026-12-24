// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Photon Controller persistent disk resource.
class const PhotonPersistentDiskVolumeSourcePatch({
  /// fsType is the filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified.
  final pulumi.Input<String?>? fsType,

  /// pdID is the ID that identifies Photon Controller persistent disk
  final pulumi.Input<String?>? pdID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fsType': ?fsType, 'pdID': ?pdID};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fsType: pulumi.decodeOptionalInput(map['fsType'], pulumi.decodeString),
      pdID: pulumi.decodeOptionalInput(map['pdID'], pulumi.decodeString),
    );
  }
}
