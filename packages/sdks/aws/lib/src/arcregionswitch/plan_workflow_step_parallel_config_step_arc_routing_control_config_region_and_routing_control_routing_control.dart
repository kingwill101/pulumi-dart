// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepArcRoutingControlConfigRegionAndRoutingControlRoutingControl({
  /// ARN of the routing control.
  required final pulumi.Input<String> routingControlArn,

  /// State of the routing control. Valid values: `On`, `Off`.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'routingControlArn': routingControlArn,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      routingControlArn: pulumi.decodeInput(
        map['routingControlArn'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
