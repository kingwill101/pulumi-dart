// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta.dart';
import 'lease_candidate_spec_coordination_k8s_io_v1alpha2.dart';

/// {@template pulumi_coordination_k8s_io_v1alpha2_lease_candidate_coordination_k8s_io_v1alpha2_args_doc}
/// The set of arguments for LeaseCandidate.
/// {@endtemplate}
/// {@macro pulumi_coordination_k8s_io_v1alpha2_lease_candidate_coordination_k8s_io_v1alpha2_args_doc}
class const LeaseCandidateCoordinationK8sIoV1alpha2Args({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// metadata is the standard object metadata. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
  final pulumi.Input<ObjectMeta?>? metadata,

  /// spec contains the specification of the Lease. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#spec-and-status
  required final pulumi.Input<LeaseCandidateSpecCoordinationK8sIoV1alpha2> spec,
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
      'spec':
          pulumi.Input.mapInputValue<
            LeaseCandidateSpecCoordinationK8sIoV1alpha2,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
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
      spec: pulumi.decodeObjectInput(
        map['spec'],
        LeaseCandidateSpecCoordinationK8sIoV1alpha2.fromMap,
      ),
    );
  }
}
