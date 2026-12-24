// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepRoute53HealthCheckConfigRecordSet({
  /// Record set identifier.
  required final pulumi.Input<String> recordSetIdentifier,

  /// AWS region.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordSetIdentifier': recordSetIdentifier,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordSetIdentifier: pulumi.decodeInput(
        map['recordSetIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
