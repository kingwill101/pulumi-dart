// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_object_reference_patch.dart';

/// Represents a cinder volume resource in Openstack. A Cinder volume must exist before mounting to a container. The volume must also be in the same region as the kubelet. Cinder volumes support ownership management and SELinux relabeling.
class const CinderVolumeSourcePatch({
  /// fsType is the filesystem type to mount. Must be a filesystem type supported by the host operating system. Examples: "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified. More info: https://examples.k8s.io/mysql-cinder-pd/README.md
  final pulumi.Input<String?>? fsType,

  /// readOnly defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts. More info: https://examples.k8s.io/mysql-cinder-pd/README.md
  final pulumi.Input<bool?>? readOnly,

  /// secretRef is optional: points to a secret object containing parameters used to connect to OpenStack.
  final pulumi.Input<LocalObjectReferencePatch?>? secretRef,

  /// volumeID used to identify the volume in cinder. More info: https://examples.k8s.io/mysql-cinder-pd/README.md
  final pulumi.Input<String?>? volumeID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fsType': ?fsType,
      'readOnly': ?readOnly,
      'secretRef':
          ?pulumi.Input.mapOptionalInputValue<
            LocalObjectReferencePatch,
            Map<String, dynamic>
          >(secretRef, (value) => value.toMap()),
      'volumeID': ?volumeID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fsType: pulumi.decodeOptionalInput(map['fsType'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      secretRef: pulumi.decodeOptionalObjectInput(
        map['secretRef'],
        LocalObjectReferencePatch.fromMap,
      ),
      volumeID: pulumi.decodeOptionalInput(
        map['volumeID'],
        pulumi.decodeString,
      ),
    );
  }
}
