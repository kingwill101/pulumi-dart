// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta.dart';
import 'csinode_spec.dart';
import 'csinode_status.dart';

/// CSINode holds information about all CSI drivers installed on a node. CSI drivers do not need to create the CSINode object directly. As long as they use the node-driver-registrar sidecar container, the kubelet will automatically populate the CSINode object for the CSI driver as part of kubelet plugin registration. CSINode has the same name as a node. If the object is missing, it means either there are no CSI Drivers available on the node, or the Kubelet version is low enough that it doesn't create this object. CSINode has an OwnerReference that points to the corresponding node object.
class const CSINode({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// metadata is the standard object metadata. metadata.name must be the Kubernetes node name.
  final pulumi.Input<ObjectMeta?>? metadata,

  /// spec is the specification of CSINode
  required final pulumi.Input<CSINodeSpec> spec,

  /// status contains health and status information for the node's storage.
  final pulumi.Input<CSINodeStatus?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<ObjectMeta, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
      'spec': pulumi.Input.mapInputValue<CSINodeSpec, Map<String, dynamic>>(
        spec,
        (value) => value.toMap(),
      ),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            CSINodeStatus,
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
        ObjectMeta.fromMap,
      ),
      spec: pulumi.decodeObjectInput(map['spec'], CSINodeSpec.fromMap),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        CSINodeStatus.fromMap,
      ),
    );
  }
}
