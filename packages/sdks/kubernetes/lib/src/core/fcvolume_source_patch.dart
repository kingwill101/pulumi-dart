// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Fibre Channel volume. Fibre Channel volumes can only be mounted as read/write once. Fibre Channel volumes support ownership management and SELinux relabeling.
class const FCVolumeSourcePatch({
  /// fsType is the filesystem type to mount. Must be a filesystem type supported by the host operating system. Ex. "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified.
  final pulumi.Input<String?>? fsType,

  /// lun is Optional: FC target lun number
  final pulumi.Input<int?>? lun,

  /// readOnly is Optional: Defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts.
  final pulumi.Input<bool?>? readOnly,

  /// targetWWNs is Optional: FC target worldwide names (WWNs)
  final pulumi.Input<List<String>?>? targetWWNs,

  /// wwids Optional: FC volume world wide identifiers (wwids) Either wwids or combination of targetWWNs and lun must be set, but not both simultaneously.
  final pulumi.Input<List<String>?>? wwids,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fsType': ?fsType,
      'lun': ?lun,
      'readOnly': ?readOnly,
      'targetWWNs': ?targetWWNs,
      'wwids': ?wwids,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fsType: pulumi.decodeOptionalInput(map['fsType'], pulumi.decodeString),
      lun: pulumi.decodeOptionalInput(map['lun'], pulumi.decodeInt),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      targetWWNs: pulumi.decodeOptionalInput(
        map['targetWWNs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      wwids: pulumi.decodeOptionalInput(
        map['wwids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
