// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_sql_pool_workload_classifier_args_doc}
/// The set of arguments for SqlPoolWorkloadClassifier.
/// {@endtemplate}
/// {@macro pulumi_synapse_sql_pool_workload_classifier_args_doc}
class const SqlPoolWorkloadClassifierArgs({
  /// The workload classifier context.
  final pulumi.Input<String?>? context,

  /// The workload classifier end time for classification.
  final pulumi.Input<String?>? endTime,

  /// The workload classifier importance.
  final pulumi.Input<String?>? importance,

  /// The workload classifier label.
  final pulumi.Input<String?>? label,

  /// The workload classifier member name.
  required final pulumi.Input<String> memberName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SQL pool name
  required final pulumi.Input<String> sqlPoolName,

  /// The workload classifier start time for classification.
  final pulumi.Input<String?>? startTime,

  /// The name of the workload classifier.
  final pulumi.Input<String?>? workloadClassifierName,

  /// The name of the workload group.
  required final pulumi.Input<String> workloadGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': ?context,
      'endTime': ?endTime,
      'importance': ?importance,
      'label': ?label,
      'memberName': memberName,
      'resourceGroupName': resourceGroupName,
      'sqlPoolName': sqlPoolName,
      'startTime': ?startTime,
      'workloadClassifierName': ?workloadClassifierName,
      'workloadGroupName': workloadGroupName,
      'workspaceName': workspaceName,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlPoolName: pulumi.decodeInput(map['sqlPoolName'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      workloadClassifierName: pulumi.decodeOptionalInput(
        map['workloadClassifierName'],
        pulumi.decodeString,
      ),
      workloadGroupName: pulumi.decodeInput(
        map['workloadGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
