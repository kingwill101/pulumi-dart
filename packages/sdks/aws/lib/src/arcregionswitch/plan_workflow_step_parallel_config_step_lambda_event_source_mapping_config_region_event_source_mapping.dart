// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepLambdaEventSourceMappingConfigRegionEventSourceMapping({
  /// ARN of the event source mapping.
  required final pulumi.Input<String> arn,

  /// ARN of the cross-account role to assume.
  final pulumi.Input<String?>? crossAccountRole,

  /// External ID for cross-account role assumption.
  final pulumi.Input<String?>? externalId,

  /// AWS region.
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'crossAccountRole': ?crossAccountRole,
      'externalId': ?externalId,
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      crossAccountRole: pulumi.decodeOptionalInput(
        map['crossAccountRole'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
