// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../meta/object_meta_patch.dart';
import 'priority_level_configuration_spec_patch_flowcontrol_apiserver_k8s_io_v1alpha1.dart';
import 'priority_level_configuration_status_patch_flowcontrol_apiserver_k8s_io_v1alpha1.dart';

/// PriorityLevelConfiguration represents the configuration of a priority level.
class const PriorityLevelConfigurationPatchFlowcontrolApiserverK8sIoV1alpha1({
  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// `metadata` is the standard object's metadata. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
  final pulumi.Input<ObjectMetaPatch?>? metadata,

  /// `spec` is the specification of the desired behavior of a "request-priority". More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#spec-and-status
  final pulumi.Input<
    PriorityLevelConfigurationSpecPatchFlowcontrolApiserverK8sIoV1alpha1?
  >?
  spec,

  /// `status` is the current status of a "request-priority". More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#spec-and-status
  final pulumi.Input<
    PriorityLevelConfigurationStatusPatchFlowcontrolApiserverK8sIoV1alpha1?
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
            PriorityLevelConfigurationSpecPatchFlowcontrolApiserverK8sIoV1alpha1,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            PriorityLevelConfigurationStatusPatchFlowcontrolApiserverK8sIoV1alpha1,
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
        PriorityLevelConfigurationSpecPatchFlowcontrolApiserverK8sIoV1alpha1
            .fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        PriorityLevelConfigurationStatusPatchFlowcontrolApiserverK8sIoV1alpha1
            .fromMap,
      ),
    );
  }
}
