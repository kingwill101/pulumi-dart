// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta_patch.dart';
import 'validating_admission_policy_spec_patch_admissionregistration_k8s_io_v1alpha1.dart';
import 'validating_admission_policy_status_patch_admissionregistration_k8s_io_v1alpha1.dart';

/// ValidatingAdmissionPolicy describes the definition of an admission validation policy that accepts or rejects an object without changing it.
class const ValidatingAdmissionPolicyPatchAdmissionregistrationK8sIoV1alpha1({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// Standard object metadata; More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata.
  final pulumi.Input<ObjectMetaPatch?>? metadata,

  /// Specification of the desired behavior of the ValidatingAdmissionPolicy.
  final pulumi.Input<
    ValidatingAdmissionPolicySpecPatchAdmissionregistrationK8sIoV1alpha1?
  >?
  spec,

  /// The status of the ValidatingAdmissionPolicy, including warnings that are useful to determine if the policy behaves in the expected way. Populated by the system. Read-only.
  final pulumi.Input<
    ValidatingAdmissionPolicyStatusPatchAdmissionregistrationK8sIoV1alpha1?
  >?
  status,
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
            ValidatingAdmissionPolicySpecPatchAdmissionregistrationK8sIoV1alpha1,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ValidatingAdmissionPolicyStatusPatchAdmissionregistrationK8sIoV1alpha1,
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
        ValidatingAdmissionPolicySpecPatchAdmissionregistrationK8sIoV1alpha1
            .fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ValidatingAdmissionPolicyStatusPatchAdmissionregistrationK8sIoV1alpha1
            .fromMap,
      ),
    );
  }
}
