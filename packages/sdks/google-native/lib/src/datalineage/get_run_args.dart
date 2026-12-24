// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalineage_v1_get_run_args_doc}
/// Arguments for getRun.
/// {@endtemplate}
/// {@macro pulumi_datalineage_v1_get_run_args_doc}
class const GetRunArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> processId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> runId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'processId': processId,
      'project': ?project,
      'runId': runId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      processId: pulumi.decodeInput(map['processId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      runId: pulumi.decodeInput(map['runId'], pulumi.decodeString),
    );
  }
}
