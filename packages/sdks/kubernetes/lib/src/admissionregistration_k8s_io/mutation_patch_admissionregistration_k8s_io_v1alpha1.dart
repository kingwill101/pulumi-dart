// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apply_configuration_patch_admissionregistration_k8s_io_v1alpha1.dart';
import 'jsonpatch_patch_admissionregistration_k8s_io_v1alpha1.dart';

/// Mutation specifies the CEL expression which is used to apply the Mutation.
class const MutationPatchAdmissionregistrationK8sIoV1alpha1({
  /// applyConfiguration defines the desired configuration values of an object. The configuration is applied to the admission object using [structured merge diff](https://github.com/kubernetes-sigs/structured-merge-diff). A CEL expression is used to create apply configuration.
  final pulumi.Input<
    ApplyConfigurationPatchAdmissionregistrationK8sIoV1alpha1?
  >?
  applyConfiguration,

  /// jsonPatch defines a [JSON patch](https://jsonpatch.com/) operation to perform a mutation to the object. A CEL expression is used to create the JSON patch.
  final pulumi.Input<JSONPatchPatchAdmissionregistrationK8sIoV1alpha1?>?
  jsonPatch,

  /// patchType indicates the patch strategy used. Allowed values are "ApplyConfiguration" and "JSONPatch". Required.
  final pulumi.Input<String?>? patchType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplyConfigurationPatchAdmissionregistrationK8sIoV1alpha1,
            Map<String, dynamic>
          >(applyConfiguration, (value) => value.toMap()),
      'jsonPatch':
          ?pulumi.Input.mapOptionalInputValue<
            JSONPatchPatchAdmissionregistrationK8sIoV1alpha1,
            Map<String, dynamic>
          >(jsonPatch, (value) => value.toMap()),
      'patchType': ?patchType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyConfiguration: pulumi.decodeOptionalObjectInput(
        map['applyConfiguration'],
        ApplyConfigurationPatchAdmissionregistrationK8sIoV1alpha1.fromMap,
      ),
      jsonPatch: pulumi.decodeOptionalObjectInput(
        map['jsonPatch'],
        JSONPatchPatchAdmissionregistrationK8sIoV1alpha1.fromMap,
      ),
      patchType: pulumi.decodeOptionalInput(
        map['patchType'],
        pulumi.decodeString,
      ),
    );
  }
}
