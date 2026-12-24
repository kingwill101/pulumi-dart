// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta_patch.dart';
import 'validating_webhook_patch_admissionregistration_k8s_io_v1beta1.dart';

/// {@template pulumi_admissionregistration_k8s_io_v1beta1_validating_webhook_configuration_patch_admissionregistration_k8s_io_v1beta1_args_doc}
/// The set of arguments for ValidatingWebhookConfigurationPatch.
/// {@endtemplate}
/// {@macro pulumi_admissionregistration_k8s_io_v1beta1_validating_webhook_configuration_patch_admissionregistration_k8s_io_v1beta1_args_doc}
class const ValidatingWebhookConfigurationPatchAdmissionregistrationK8sIoV1beta1Args({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// Standard object metadata; More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata.
  final pulumi.Input<ObjectMetaPatch?>? metadata,

  /// Webhooks is a list of webhooks and the affected resources and operations.
  final pulumi.Input<
    List<ValidatingWebhookPatchAdmissionregistrationK8sIoV1beta1>?
  >?
  webhooks,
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
      'webhooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ValidatingWebhookPatchAdmissionregistrationK8sIoV1beta1>,
            List<Map<String, dynamic>>
          >(
            webhooks,
            (value) =>
                pulumi.Input.encodeList<
                  ValidatingWebhookPatchAdmissionregistrationK8sIoV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      webhooks: pulumi.decodeOptionalInput(
        map['webhooks'],
        (value) => pulumi.decodeObjectList(
          value,
          ValidatingWebhookPatchAdmissionregistrationK8sIoV1beta1.fromMap,
        ),
      ),
    );
  }
}
