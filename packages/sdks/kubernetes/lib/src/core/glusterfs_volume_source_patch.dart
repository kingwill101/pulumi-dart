// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Glusterfs mount that lasts the lifetime of a pod. Glusterfs volumes do not support ownership management or SELinux relabeling.
class const GlusterfsVolumeSourcePatch({
  /// endpoints is the endpoint name that details Glusterfs topology.
  final pulumi.Input<String?>? endpoints,

  /// path is the Glusterfs volume path. More info: https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
  final pulumi.Input<String?>? path,

  /// readOnly here will force the Glusterfs volume to be mounted with read-only permissions. Defaults to false. More info: https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
  final pulumi.Input<bool?>? readOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoints': ?endpoints,
      'path': ?path,
      'readOnly': ?readOnly,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
    );
  }
}
