// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PortworxVolumeSource represents a Portworx volume resource.
class const PortworxVolumeSourcePatch({
  /// fSType represents the filesystem type to mount Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs". Implicitly inferred to be "ext4" if unspecified.
  final pulumi.Input<String?>? fsType,

  /// readOnly defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
  final pulumi.Input<bool?>? readOnly,

  /// volumeID uniquely identifies a Portworx volume
  final pulumi.Input<String?>? volumeID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fsType': ?fsType,
      'readOnly': ?readOnly,
      'volumeID': ?volumeID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fsType: pulumi.decodeOptionalInput(map['fsType'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      volumeID: pulumi.decodeOptionalInput(
        map['volumeID'],
        pulumi.decodeString,
      ),
    );
  }
}
