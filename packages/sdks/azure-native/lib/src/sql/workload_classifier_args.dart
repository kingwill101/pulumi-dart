// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_workload_classifier_args_doc}
/// The set of arguments for WorkloadClassifier.
/// {@endtemplate}
/// {@macro pulumi_sql_workload_classifier_args_doc}
class const WorkloadClassifierArgs({
  /// The workload classifier context.
  final pulumi.Input<String?>? context,

  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The workload classifier end time for classification.
  final pulumi.Input<String?>? endTime,

  /// The workload classifier importance.
  final pulumi.Input<String?>? importance,

  /// The workload classifier label.
  final pulumi.Input<String?>? label,

  /// The workload classifier member name.
  required final pulumi.Input<String> memberName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The workload classifier start time for classification.
  final pulumi.Input<String?>? startTime,

  /// The name of the workload classifier to create/update.
  final pulumi.Input<String?>? workloadClassifierName,

  /// The name of the workload group from which to receive the classifier from.
  required final pulumi.Input<String> workloadGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': ?context,
      'databaseName': databaseName,
      'endTime': ?endTime,
      'importance': ?importance,
      'label': ?label,
      'memberName': memberName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'startTime': ?startTime,
      'workloadClassifierName': ?workloadClassifierName,
      'workloadGroupName': workloadGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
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
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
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
    );
  }
}
