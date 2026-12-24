// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bigquery_v2_get_routine_args_doc}
/// Arguments for getRoutine.
/// {@endtemplate}
/// {@macro pulumi_bigquery_v2_get_routine_args_doc}
class const GetRoutineArgs({
  required final pulumi.Input<String> datasetId,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? readMask,
  required final pulumi.Input<String> routineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'project': ?project,
      'readMask': ?readMask,
      'routineId': routineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      readMask: pulumi.decodeOptionalInput(
        map['readMask'],
        pulumi.decodeString,
      ),
      routineId: pulumi.decodeInput(map['routineId'], pulumi.decodeString),
    );
  }
}
