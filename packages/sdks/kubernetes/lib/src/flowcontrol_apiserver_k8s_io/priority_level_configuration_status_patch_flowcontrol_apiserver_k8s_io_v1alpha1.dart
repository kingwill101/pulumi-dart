// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'priority_level_configuration_condition_patch_flowcontrol_apiserver_k8s_io_v1alpha1.dart';

/// PriorityLevelConfigurationStatus represents the current state of a "request-priority".
class const PriorityLevelConfigurationStatusPatchFlowcontrolApiserverK8sIoV1alpha1({
  /// `conditions` is the current state of "request-priority".
  final pulumi.Input<
    List<
      PriorityLevelConfigurationConditionPatchFlowcontrolApiserverK8sIoV1alpha1
    >?
  >?
  conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PriorityLevelConfigurationConditionPatchFlowcontrolApiserverK8sIoV1alpha1
            >,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  PriorityLevelConfigurationConditionPatchFlowcontrolApiserverK8sIoV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          PriorityLevelConfigurationConditionPatchFlowcontrolApiserverK8sIoV1alpha1
              .fromMap,
        ),
      ),
    );
  }
}
