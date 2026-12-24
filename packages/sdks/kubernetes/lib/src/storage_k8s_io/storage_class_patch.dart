// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/topology_selector_term_patch.dart';
import '../meta/object_meta_patch.dart';

/// StorageClass describes the parameters for a class of storage for which PersistentVolumes can be dynamically provisioned.
///
/// StorageClasses are non-namespaced; the name of the storage class according to etcd is in ObjectMeta.Name.
class const StorageClassPatch({
  /// allowVolumeExpansion shows whether the storage class allow volume expand.
  final pulumi.Input<bool?>? allowVolumeExpansion,

  /// allowedTopologies restrict the node topologies where volumes can be dynamically provisioned. Each volume plugin defines its own supported topology specifications. An empty TopologySelectorTerm list means there is no topology restriction. This field is only honored by servers that enable the VolumeScheduling feature.
  final pulumi.Input<List<TopologySelectorTermPatch>?>? allowedTopologies,

  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// metadata is the standard object metadata. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
  final pulumi.Input<ObjectMetaPatch?>? metadata,

  /// mountOptions controls the mountOptions for dynamically provisioned PersistentVolumes of this storage class. e.g. ["ro", "soft"]. Not validated - mount of the PVs will simply fail if one is invalid.
  final pulumi.Input<List<String>?>? mountOptions,

  /// parameters holds the parameters for the provisioner that should create volumes of this storage class.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// provisioner indicates the type of the provisioner.
  final pulumi.Input<String?>? provisioner,

  /// reclaimPolicy controls the reclaimPolicy for dynamically provisioned PersistentVolumes of this storage class. Defaults to Delete.
  final pulumi.Input<String?>? reclaimPolicy,

  /// volumeBindingMode indicates how PersistentVolumeClaims should be provisioned and bound.  When unset, VolumeBindingImmediate is used. This field is only honored by servers that enable the VolumeScheduling feature.
  final pulumi.Input<String?>? volumeBindingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowVolumeExpansion': ?allowVolumeExpansion,
      'allowedTopologies':
          ?pulumi.Input.mapOptionalInputValue<
            List<TopologySelectorTermPatch>,
            List<Map<String, dynamic>>
          >(
            allowedTopologies,
            (value) =>
                pulumi.Input.encodeList<
                  TopologySelectorTermPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiVersion': ?apiVersion,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectMetaPatch,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'mountOptions': ?mountOptions,
      'parameters': ?parameters,
      'provisioner': ?provisioner,
      'reclaimPolicy': ?reclaimPolicy,
      'volumeBindingMode': ?volumeBindingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowVolumeExpansion: pulumi.decodeOptionalInput(
        map['allowVolumeExpansion'],
        pulumi.decodeBool,
      ),
      allowedTopologies: pulumi.decodeOptionalInput(
        map['allowedTopologies'],
        (value) =>
            pulumi.decodeObjectList(value, TopologySelectorTermPatch.fromMap),
      ),
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ObjectMetaPatch.fromMap,
      ),
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioner: pulumi.decodeOptionalInput(
        map['provisioner'],
        pulumi.decodeString,
      ),
      reclaimPolicy: pulumi.decodeOptionalInput(
        map['reclaimPolicy'],
        pulumi.decodeString,
      ),
      volumeBindingMode: pulumi.decodeOptionalInput(
        map['volumeBindingMode'],
        pulumi.decodeString,
      ),
    );
  }
}
