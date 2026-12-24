// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dlp_v2_get_job_trigger_args_doc}
/// Arguments for getJobTrigger.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_get_job_trigger_args_doc}
class const GetJobTriggerArgs({
  required final pulumi.Input<String> jobTriggerId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobTriggerId': jobTriggerId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobTriggerId: pulumi.decodeInput(
        map['jobTriggerId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
