// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_environment_rotation_schedule_args_doc}
/// The set of arguments for EnvironmentRotationSchedule.
/// {@endtemplate}
/// {@macro pulumi_index_environment_rotation_schedule_args_doc}
class const EnvironmentRotationScheduleArgs({
  /// Environment name.
  required final pulumi.Input<String> environment,

  /// Organization name.
  required final pulumi.Input<String> organization,

  /// Project name.
  required final pulumi.Input<String> project,

  /// Cron expression for recurring scheduled rotations. If you are supplying this, do not supply timestamp.
  final pulumi.Input<String?>? scheduleCron,

  /// The time at which the rotation should run, in ISO 8601 format. Eg: 2020-01-01T00:00:00Z. If you are supplying this, do not supply scheduleCron.
  final pulumi.Input<String?>? timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environment': environment,
      'organization': organization,
      'project': project,
      'scheduleCron': ?scheduleCron,
      'timestamp': ?timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      scheduleCron: pulumi.decodeOptionalInput(
        map['scheduleCron'],
        pulumi.decodeString,
      ),
      timestamp: pulumi.decodeOptionalInput(
        map['timestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
