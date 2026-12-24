// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_deployments_scheduled_deployment_args_doc}
/// The set of arguments for ScheduledDeployment.
/// {@endtemplate}
/// {@macro pulumi_api_deployments_scheduled_deployment_args_doc}
class const ScheduledDeploymentArgs({
  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The project name
  required final pulumi.Input<String> projectName,

  /// Deployment request payload to execute when the schedule fires. This has the same shape and semantics as CreateDeploymentRequest used for immediate deployments.
  final pulumi.Input<dynamic>? request,

  /// Cron expression defining a recurring schedule for this deployment. When set, scheduleOnce must be null. Uses standard 5-field cron syntax (MIN HOUR DOM MON DOW) and is evaluated in UTC.
  final pulumi.Input<String?>? scheduleCron,

  /// The schedule identifier
  final pulumi.Input<String?>? scheduleID,

  /// Single point-in-time schedule for this deployment. When set, scheduleCron must be null. The value must be an ISO 8601 timestamp with timezone.
  final pulumi.Input<String?>? scheduleOnce,

  /// The stack name
  required final pulumi.Input<String> stackName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orgName': orgName,
      'projectName': projectName,
      'request': ?request,
      'scheduleCron': ?scheduleCron,
      'scheduleID': ?scheduleID,
      'scheduleOnce': ?scheduleOnce,
      'stackName': stackName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      request: pulumi.decodeOptionalInput(map['request'], (value) => value),
      scheduleCron: pulumi.decodeOptionalInput(
        map['scheduleCron'],
        pulumi.decodeString,
      ),
      scheduleID: pulumi.decodeOptionalInput(
        map['scheduleID'],
        pulumi.decodeString,
      ),
      scheduleOnce: pulumi.decodeOptionalInput(
        map['scheduleOnce'],
        pulumi.decodeString,
      ),
      stackName: pulumi.decodeInput(map['stackName'], pulumi.decodeString),
    );
  }
}
