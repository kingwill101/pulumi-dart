// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/list_meta.dart';
import 'validating_admission_policy_binding_admissionregistration_k8s_io_v1alpha1.dart';

/// {@template pulumi_admissionregistration_k8s_io_v1alpha1_validating_admission_policy_binding_list_admissionregistration_k8s_io_v1alpha1_args_doc}
/// The set of arguments for ValidatingAdmissionPolicyBindingList.
/// {@endtemplate}
/// {@macro pulumi_admissionregistration_k8s_io_v1alpha1_validating_admission_policy_binding_list_admissionregistration_k8s_io_v1alpha1_args_doc}
class const ValidatingAdmissionPolicyBindingListAdmissionregistrationK8sIoV1alpha1Args({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// List of PolicyBinding.
  required final pulumi.Input<
    List<ValidatingAdmissionPolicyBindingAdmissionregistrationK8sIoV1alpha1>
  >
  items,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// Standard list metadata. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<ListMeta?>? metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': ?apiVersion,
      'items':
          pulumi.Input.mapInputValue<
            List<
              ValidatingAdmissionPolicyBindingAdmissionregistrationK8sIoV1alpha1
            >,
            List<Map<String, dynamic>>
          >(
            items,
            (value) =>
                pulumi.Input.encodeList<
                  ValidatingAdmissionPolicyBindingAdmissionregistrationK8sIoV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<ListMeta, Map<String, dynamic>>(
            metadata,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      items: pulumi.decodeInput(
        map['items'],
        (value) => pulumi.decodeObjectList(
          value,
          ValidatingAdmissionPolicyBindingAdmissionregistrationK8sIoV1alpha1
              .fromMap,
        ),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ListMeta.fromMap,
      ),
    );
  }
}
