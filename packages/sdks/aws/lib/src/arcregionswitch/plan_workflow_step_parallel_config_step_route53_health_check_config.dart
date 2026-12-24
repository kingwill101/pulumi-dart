// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_parallel_config_step_route53_health_check_config_record_set.dart';

class const PlanWorkflowStepParallelConfigStepRoute53HealthCheckConfig({
  /// ARN of the cross-account role to assume.
  final pulumi.Input<String?>? crossAccountRole,

  /// External ID for cross-account role assumption.
  final pulumi.Input<String?>? externalId,

  /// Route53 hosted zone ID.
  required final pulumi.Input<String> hostedZoneId,

  /// DNS record name.
  required final pulumi.Input<String> recordName,

  /// Configuration block for record sets. See `recordSet` Block for details.
  final pulumi.Input<
    List<PlanWorkflowStepParallelConfigStepRoute53HealthCheckConfigRecordSet>?
  >?
  recordSets,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossAccountRole': ?crossAccountRole,
      'externalId': ?externalId,
      'hostedZoneId': hostedZoneId,
      'recordName': recordName,
      'recordSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PlanWorkflowStepParallelConfigStepRoute53HealthCheckConfigRecordSet
            >,
            List<Map<String, dynamic>>
          >(
            recordSets,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfigStepRoute53HealthCheckConfigRecordSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeoutMinutes': ?timeoutMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossAccountRole: pulumi.decodeOptionalInput(
        map['crossAccountRole'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      hostedZoneId: pulumi.decodeInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      recordName: pulumi.decodeInput(map['recordName'], pulumi.decodeString),
      recordSets: pulumi.decodeOptionalInput(
        map['recordSets'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfigStepRoute53HealthCheckConfigRecordSet
              .fromMap,
        ),
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
