// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Glusterfs mount that lasts the lifetime of a pod. Glusterfs volumes do not support ownership management or SELinux relabeling.
class const GlusterfsPersistentVolumeSourcePatch({
  /// endpoints is the endpoint name that details Glusterfs topology. More info: https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
  final pulumi.Input<String?>? endpoints,

  /// endpointsNamespace is the namespace that contains Glusterfs endpoint. If this field is empty, the EndpointNamespace defaults to the same namespace as the bound PVC. More info: https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
  final pulumi.Input<String?>? endpointsNamespace,

  /// path is the Glusterfs volume path. More info: https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
  final pulumi.Input<String?>? path,

  /// readOnly here will force the Glusterfs volume to be mounted with read-only permissions. Defaults to false. More info: https://examples.k8s.io/volumes/glusterfs/README.md#create-a-pod
  final pulumi.Input<bool?>? readOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoints': ?endpoints,
      'endpointsNamespace': ?endpointsNamespace,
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
      endpointsNamespace: pulumi.decodeOptionalInput(
        map['endpointsNamespace'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
    );
  }
}
