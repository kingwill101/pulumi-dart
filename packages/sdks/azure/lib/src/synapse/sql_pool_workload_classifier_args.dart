// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_sql_pool_workload_classifier_sql_pool_workload_classifier_args_doc}
/// The set of arguments for SqlPoolWorkloadClassifier.
/// {@endtemplate}
/// {@macro pulumi_synapse_sql_pool_workload_classifier_sql_pool_workload_classifier_args_doc}
class const SqlPoolWorkloadClassifierArgs({
  /// Specifies the session context value that a request can be classified against.
  final pulumi.Input<String?>? context,

  /// The workload classifier end time for classification. It's of the `HH:MM` format in UTC time zone.
  final pulumi.Input<String?>? endTime,

  /// The workload classifier importance. The allowed values are `low`, `belowNormal`, `normal`, `aboveNormal` and `high`.
  final pulumi.Input<String?>? importance,

  /// Specifies the label value that a request can be classified against.
  final pulumi.Input<String?>? label,

  /// The workload classifier member name used to classified against.
  required final pulumi.Input<String> memberName,

  /// The name which should be used for this Synapse SQL Pool Workload Classifier. Changing this forces a new Synapse SQL Pool Workload Classifier to be created.
  final pulumi.Input<String?>? name,

  /// The workload classifier start time for classification. It's of the `HH:MM` format in UTC time zone.
  final pulumi.Input<String?>? startTime,

  /// The ID of the Synapse SQL Pool Workload Group. Changing this forces a new Synapse SQL Pool Workload Classifier to be created.
  required final pulumi.Input<String> workloadGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': ?context,
      'endTime': ?endTime,
      'importance': ?importance,
      'label': ?label,
      'memberName': memberName,
      'name': ?name,
      'startTime': ?startTime,
      'workloadGroupId': workloadGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      importance: pulumi.decodeOptionalInput(
        map['importance'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      memberName: pulumi.decodeInput(map['memberName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      workloadGroupId: pulumi.decodeInput(
        map['workloadGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
