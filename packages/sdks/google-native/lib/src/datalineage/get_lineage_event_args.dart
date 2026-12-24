// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalineage_v1_get_lineage_event_args_doc}
/// Arguments for getLineageEvent.
/// {@endtemplate}
/// {@macro pulumi_datalineage_v1_get_lineage_event_args_doc}
class const GetLineageEventArgs({
  required final pulumi.Input<String> lineageEventId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> processId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> runId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lineageEventId': lineageEventId,
      'location': location,
      'processId': processId,
      'project': ?project,
      'runId': runId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lineageEventId: pulumi.decodeInput(
        map['lineageEventId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      processId: pulumi.decodeInput(map['processId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      runId: pulumi.decodeInput(map['runId'], pulumi.decodeString),
    );
  }
}
