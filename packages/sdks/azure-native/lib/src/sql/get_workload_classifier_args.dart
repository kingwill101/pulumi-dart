// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_workload_classifier_args_doc}
/// Arguments for getWorkloadClassifier.
/// {@endtemplate}
/// {@macro pulumi_sql_get_workload_classifier_args_doc}
class const GetWorkloadClassifierArgs({
  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The name of the workload classifier.
  required final pulumi.Input<String> workloadClassifierName,

  /// The name of the workload group from which to receive the classifier from.
  required final pulumi.Input<String> workloadGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'workloadClassifierName': workloadClassifierName,
      'workloadGroupName': workloadGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      workloadClassifierName: pulumi.decodeInput(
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
