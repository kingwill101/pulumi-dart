// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta_patch.dart';
import 'persistent_volume_spec_patch.dart';
import 'persistent_volume_status_patch.dart';

/// PersistentVolume (PV) is a storage resource provisioned by an administrator. It is analogous to a node. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes
class const PersistentVolumePatch({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// Standard object's metadata. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
  final pulumi.Input<ObjectMetaPatch?>? metadata,

  /// spec defines a specification of a persistent volume owned by the cluster. Provisioned by an administrator. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistent-volumes
  final pulumi.Input<PersistentVolumeSpecPatch?>? spec,

  /// status represents the current information/status for the persistent volume. Populated by the system. Read-only. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#persistent-volumes
  final pulumi.Input<PersistentVolumeStatusPatch?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectMetaPatch,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'spec':
          ?pulumi.Input.mapOptionalInputValue<
            PersistentVolumeSpecPatch,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            PersistentVolumeStatusPatch,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ObjectMetaPatch.fromMap,
      ),
      spec: pulumi.decodeOptionalObjectInput(
        map['spec'],
        PersistentVolumeSpecPatch.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        PersistentVolumeStatusPatch.fromMap,
      ),
    );
  }
}
