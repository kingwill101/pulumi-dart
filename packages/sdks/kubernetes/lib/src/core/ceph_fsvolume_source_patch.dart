// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_object_reference_patch.dart';

/// Represents a Ceph Filesystem mount that lasts the lifetime of a pod Cephfs volumes do not support ownership management or SELinux relabeling.
class const CephFSVolumeSourcePatch({
  /// monitors is Required: Monitors is a collection of Ceph monitors More info: https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
  final pulumi.Input<List<String>?>? monitors,

  /// path is Optional: Used as the mounted root, rather than the full Ceph tree, default is /
  final pulumi.Input<String?>? path,

  /// readOnly is Optional: Defaults to false (read/write). ReadOnly here will force the ReadOnly setting in VolumeMounts. More info: https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
  final pulumi.Input<bool?>? readOnly,

  /// secretFile is Optional: SecretFile is the path to key ring for User, default is /etc/ceph/user.secret More info: https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
  final pulumi.Input<String?>? secretFile,

  /// secretRef is Optional: SecretRef is reference to the authentication secret for User, default is empty. More info: https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
  final pulumi.Input<LocalObjectReferencePatch?>? secretRef,

  /// user is optional: User is the rados user name, default is admin More info: https://examples.k8s.io/volumes/cephfs/README.md#how-to-use-it
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitors': ?monitors,
      'path': ?path,
      'readOnly': ?readOnly,
      'secretFile': ?secretFile,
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
      monitors: pulumi.decodeOptionalInput(
        map['monitors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      secretFile: pulumi.decodeOptionalInput(
        map['secretFile'],
        pulumi.decodeString,
      ),
      secretRef: pulumi.decodeOptionalObjectInput(
        map['secretRef'],
        LocalObjectReferencePatch.fromMap,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
