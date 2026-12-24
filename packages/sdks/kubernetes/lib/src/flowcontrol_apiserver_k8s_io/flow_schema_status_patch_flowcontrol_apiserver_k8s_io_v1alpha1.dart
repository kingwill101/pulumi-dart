// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_schema_condition_patch_flowcontrol_apiserver_k8s_io_v1alpha1.dart';

/// FlowSchemaStatus represents the current state of a FlowSchema.
class const FlowSchemaStatusPatchFlowcontrolApiserverK8sIoV1alpha1({
  /// `conditions` is a list of the current states of FlowSchema.
  final pulumi.Input<
    List<FlowSchemaConditionPatchFlowcontrolApiserverK8sIoV1alpha1>?
  >?
  conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FlowSchemaConditionPatchFlowcontrolApiserverK8sIoV1alpha1>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  FlowSchemaConditionPatchFlowcontrolApiserverK8sIoV1alpha1,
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
          FlowSchemaConditionPatchFlowcontrolApiserverK8sIoV1alpha1.fromMap,
        ),
      ),
    );
  }
}
