// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_object_reference_patch.dart';

/// Represents a Rados Block Device mount that lasts the lifetime of a pod. RBD volumes support ownership management and SELinux relabeling.
class const RBDVolumeSourcePatch({
  /// fsType is the filesystem type of the volume that you want to mount. Tip: Ensure that the filesystem type is supported by the host operating system. Examples: "ext4", "xfs", "ntfs". Implicitly inferred to be "ext4" if unspecified. More info: https://kubernetes.io/docs/concepts/storage/volumes#rbd
  final pulumi.Input<String?>? fsType,

  /// image is the rados image name. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
  final pulumi.Input<String?>? image,

  /// keyring is the path to key ring for RBDUser. Default is /etc/ceph/keyring. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
  final pulumi.Input<String?>? keyring,

  /// monitors is a collection of Ceph monitors. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
  final pulumi.Input<List<String>?>? monitors,

  /// pool is the rados pool name. Default is rbd. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
  final pulumi.Input<String?>? pool,

  /// readOnly here will force the ReadOnly setting in VolumeMounts. Defaults to false. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
  final pulumi.Input<bool?>? readOnly,

  /// secretRef is name of the authentication secret for RBDUser. If provided overrides keyring. Default is nil. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
  final pulumi.Input<LocalObjectReferencePatch?>? secretRef,

  /// user is the rados user name. Default is admin. More info: https://examples.k8s.io/volumes/rbd/README.md#how-to-use-it
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fsType': ?fsType,
      'image': ?image,
      'keyring': ?keyring,
      'monitors': ?monitors,
      'pool': ?pool,
      'readOnly': ?readOnly,
      'secretRef':
          ?pulumi.Input.mapOptionalInputValue<
            LocalObjectReferencePatch,
            Map<String, dynamic>
          >(secretRef, (value) => value.toMap()),
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fsType: pulumi.decodeOptionalInput(map['fsType'], pulumi.decodeString),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      keyring: pulumi.decodeOptionalInput(map['keyring'], pulumi.decodeString),
      monitors: pulumi.decodeOptionalInput(
        map['monitors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pool: pulumi.decodeOptionalInput(map['pool'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      secretRef: pulumi.decodeOptionalObjectInput(
        map['secretRef'],
        LocalObjectReferencePatch.fromMap,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
