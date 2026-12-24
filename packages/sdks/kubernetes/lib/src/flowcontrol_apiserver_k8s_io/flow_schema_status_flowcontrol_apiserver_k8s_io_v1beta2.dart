// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_schema_condition_flowcontrol_apiserver_k8s_io_v1beta2.dart';

/// FlowSchemaStatus represents the current state of a FlowSchema.
class const FlowSchemaStatusFlowcontrolApiserverK8sIoV1beta2({
  /// `conditions` is a list of the current states of FlowSchema.
  final pulumi.Input<
    List<FlowSchemaConditionFlowcontrolApiserverK8sIoV1beta2>?
  >?
  conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FlowSchemaConditionFlowcontrolApiserverK8sIoV1beta2>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  FlowSchemaConditionFlowcontrolApiserverK8sIoV1beta2,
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
          FlowSchemaConditionFlowcontrolApiserverK8sIoV1beta2.fromMap,
        ),
      ),
    );
  }
}
