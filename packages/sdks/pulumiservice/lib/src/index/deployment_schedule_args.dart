// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pulumi_operation.dart';

/// {@template pulumi_index_deployment_schedule_args_doc}
/// The set of arguments for DeploymentSchedule.
/// {@endtemplate}
/// {@macro pulumi_index_deployment_schedule_args_doc}
class const DeploymentScheduleArgs({
  /// Organization name.
  required final pulumi.Input<String> organization,

  /// Project name.
  required final pulumi.Input<String> project,

  /// Which command to run.
  required final pulumi.Input<PulumiOperation> pulumiOperation,

  /// Cron expression for recurring scheduled runs. If you are supplying this, do not supply timestamp.
  final pulumi.Input<String?>? scheduleCron,

  /// Stack name.
  required final pulumi.Input<String> stack,

  /// The time at which the schedule should run, in ISO 8601 format. Eg: 2020-01-01T00:00:00Z. If you are supplying this, do not supply scheduleCron.
  final pulumi.Input<String?>? timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organization': organization,
      'project': project,
      'pulumiOperation': pulumi.Input.mapInputValue<PulumiOperation, String>(
        pulumiOperation,
        (value) => value.wireValue,
      ),
      'scheduleCron': ?scheduleCron,
      'stack': stack,
      'timestamp': ?timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      pulumiOperation: pulumi.decodeEnumInput(
        map['pulumiOperation'],
        PulumiOperation.fromValue,
      ),
      scheduleCron: pulumi.decodeOptionalInput(
        map['scheduleCron'],
        pulumi.decodeString,
      ),
      stack: pulumi.decodeInput(map['stack'], pulumi.decodeString),
      timestamp: pulumi.decodeOptionalInput(
        map['timestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
