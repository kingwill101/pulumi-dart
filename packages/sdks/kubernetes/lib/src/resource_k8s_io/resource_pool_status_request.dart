// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta.dart';
import 'resource_pool_status_request_spec.dart';
import 'resource_pool_status_request_status.dart';

/// ResourcePoolStatusRequest triggers a one-time calculation of resource pool status based on the provided filters. Once status is set, the request is considered complete and will not be reprocessed. Users should delete and recreate requests to get updated information.
class const ResourcePoolStatusRequest({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// Standard object metadata
  required final pulumi.Input<ObjectMeta> metadata,

  /// Spec defines the filters for which pools to include in the status. The spec is immutable once created.
  required final pulumi.Input<ResourcePoolStatusRequestSpec> spec,

  /// Status is populated by the controller with the calculated pool status. When status is non-nil, the request is considered complete and the entire object becomes immutable.
  final pulumi.Input<ResourcePoolStatusRequestStatus?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'kind': ?kind,
      'metadata': pulumi.Input.mapInputValue<ObjectMeta, Map<String, dynamic>>(
        metadata,
        (value) => value.toMap(),
      ),
      'spec':
          pulumi.Input.mapInputValue<
            ResourcePoolStatusRequestSpec,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ResourcePoolStatusRequestStatus,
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
      metadata: pulumi.decodeObjectInput(map['metadata'], ObjectMeta.fromMap),
      spec: pulumi.decodeObjectInput(
        map['spec'],
        ResourcePoolStatusRequestSpec.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ResourcePoolStatusRequestStatus.fromMap,
      ),
    );
  }
}
