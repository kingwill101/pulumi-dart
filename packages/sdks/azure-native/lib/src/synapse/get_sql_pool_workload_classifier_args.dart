// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_get_sql_pool_workload_classifier_args_doc}
/// Arguments for getSqlPoolWorkloadClassifier.
/// {@endtemplate}
/// {@macro pulumi_synapse_get_sql_pool_workload_classifier_args_doc}
class const GetSqlPoolWorkloadClassifierArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SQL pool name
  required final pulumi.Input<String> sqlPoolName,

  /// The name of the workload classifier.
  required final pulumi.Input<String> workloadClassifierName,

  /// The name of the workload group.
  required final pulumi.Input<String> workloadGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sqlPoolName': sqlPoolName,
      'workloadClassifierName': workloadClassifierName,
      'workloadGroupName': workloadGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlPoolName: pulumi.decodeInput(map['sqlPoolName'], pulumi.decodeString),
      workloadClassifierName: pulumi.decodeInput(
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
