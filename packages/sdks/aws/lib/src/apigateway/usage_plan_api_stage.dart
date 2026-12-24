// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'usage_plan_api_stage_throttle.dart';

class const UsagePlanApiStage({
  /// API ID of the associated API stage in a usage plan.
  required final pulumi.Input<String> apiId,

  /// API stage name of the associated API stage in a usage plan.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> stage,

  /// Throttling limits applied to the API stage. See `throttle` Block below.
  final pulumi.Input<List<UsagePlanApiStageThrottle>?>? throttles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'stage': stage,
      'throttles':
          ?pulumi.Input.mapOptionalInputValue<
            List<UsagePlanApiStageThrottle>,
            List<Map<String, dynamic>>
          >(
            throttles,
            (value) =>
                pulumi.Input.encodeList<
                  UsagePlanApiStageThrottle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      throttles: pulumi.decodeOptionalInput(
        map['throttles'],
        (value) =>
            pulumi.decodeObjectList(value, UsagePlanApiStageThrottle.fromMap),
      ),
    );
  }
}
