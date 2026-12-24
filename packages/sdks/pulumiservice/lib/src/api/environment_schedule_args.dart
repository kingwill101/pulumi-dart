// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_esc_environment_schedule_args_doc}
/// The set of arguments for EnvironmentSchedule.
/// {@endtemplate}
/// {@macro pulumi_api_esc_environment_schedule_args_doc}
class const EnvironmentScheduleArgs({
  /// The environment name
  required final pulumi.Input<String> envName,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The project name
  required final pulumi.Input<String> projectName,

  /// The schedule cron
  final pulumi.Input<String?>? scheduleCron,

  /// The schedule ID
  final pulumi.Input<String?>? scheduleID,

  /// The schedule once
  final pulumi.Input<String?>? scheduleOnce,

  /// The secret rotation request
  final pulumi.Input<dynamic>? secretRotationRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'envName': envName,
      'orgName': orgName,
      'projectName': projectName,
      'scheduleCron': ?scheduleCron,
      'scheduleID': ?scheduleID,
      'scheduleOnce': ?scheduleOnce,
      'secretRotationRequest': ?secretRotationRequest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      envName: pulumi.decodeInput(map['envName'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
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
      secretRotationRequest: pulumi.decodeOptionalInput(
        map['secretRotationRequest'],
        (value) => value,
      ),
    );
  }
}
