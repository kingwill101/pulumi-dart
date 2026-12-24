// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_transcoder_v1_get_job_template_args_doc}
/// Arguments for getJobTemplate.
/// {@endtemplate}
/// {@macro pulumi_transcoder_v1_get_job_template_args_doc}
class const GetJobTemplateArgs({
  required final pulumi.Input<String> jobTemplateId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobTemplateId': jobTemplateId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobTemplateId: pulumi.decodeInput(
        map['jobTemplateId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
