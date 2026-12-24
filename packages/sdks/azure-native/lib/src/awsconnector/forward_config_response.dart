// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_group_stickiness_config_response.dart';
import 'target_group_tuple_response.dart';

/// Definition of ForwardConfig
class const ForwardConfigResponse({
  /// Information about the target group stickiness for a rule. Information about the target group stickiness for a rule.
  final pulumi.Input<TargetGroupStickinessConfigResponse?>?
  targetGroupStickinessConfig,

  /// Information about how traffic will be distributed between multiple target groups in a forward rule.
  final pulumi.Input<List<TargetGroupTupleResponse>?>? targetGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetGroupStickinessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TargetGroupStickinessConfigResponse,
            Map<String, dynamic>
          >(targetGroupStickinessConfig, (value) => value.toMap()),
      'targetGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<TargetGroupTupleResponse>,
            List<Map<String, dynamic>>
          >(
            targetGroups,
            (value) =>
                pulumi.Input.encodeList<
                  TargetGroupTupleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetGroupStickinessConfig: pulumi.decodeOptionalObjectInput(
        map['targetGroupStickinessConfig'],
        TargetGroupStickinessConfigResponse.fromMap,
      ),
      targetGroups: pulumi.decodeOptionalInput(
        map['targetGroups'],
        (value) =>
            pulumi.decodeObjectList(value, TargetGroupTupleResponse.fromMap),
      ),
    );
  }
}
