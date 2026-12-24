// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dlp_v2_get_dlp_job_args_doc}
/// Arguments for getDlpJob.
/// {@endtemplate}
/// {@macro pulumi_dlp_v2_get_dlp_job_args_doc}
class const GetDlpJobArgs({
  required final pulumi.Input<String> dlpJobId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dlpJobId': dlpJobId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dlpJobId: pulumi.decodeInput(map['dlpJobId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
