// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepEcsCapacityIncreaseConfigService({
  /// ARN of the ECS cluster.
  required final pulumi.Input<String> clusterArn,

  /// ARN of the cross-account role to assume.
  final pulumi.Input<String?>? crossAccountRole,

  /// External ID for cross-account role assumption.
  final pulumi.Input<String?>? externalId,

  /// ARN of the ECS service.
  required final pulumi.Input<String> serviceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterArn': clusterArn,
      'crossAccountRole': ?crossAccountRole,
      'externalId': ?externalId,
      'serviceArn': serviceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterArn: pulumi.decodeInput(map['clusterArn'], pulumi.decodeString),
      crossAccountRole: pulumi.decodeOptionalInput(
        map['crossAccountRole'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      serviceArn: pulumi.decodeInput(map['serviceArn'], pulumi.decodeString),
    );
  }
}
