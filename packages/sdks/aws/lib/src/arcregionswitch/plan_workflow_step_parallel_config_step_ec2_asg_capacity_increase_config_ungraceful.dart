// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepEc2AsgCapacityIncreaseConfigUngraceful({
  /// Minimum success percentage required.
  required final pulumi.Input<int> minimumSuccessPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimumSuccessPercentage': minimumSuccessPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumSuccessPercentage: pulumi.decodeInput(
        map['minimumSuccessPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
