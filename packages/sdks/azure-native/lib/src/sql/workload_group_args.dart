// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_workload_group_args_doc}
/// The set of arguments for WorkloadGroup.
/// {@endtemplate}
/// {@macro pulumi_sql_workload_group_args_doc}
class const WorkloadGroupArgs({
  /// The name of the database.
  required final pulumi.Input<String> databaseName,

  /// The workload group importance level.
  final pulumi.Input<String?>? importance,

  /// The workload group cap percentage resource.
  required final pulumi.Input<int> maxResourcePercent,

  /// The workload group request maximum grant percentage.
  final pulumi.Input<double?>? maxResourcePercentPerRequest,

  /// The workload group minimum percentage resource.
  required final pulumi.Input<int> minResourcePercent,

  /// The workload group request minimum grant percentage.
  required final pulumi.Input<double> minResourcePercentPerRequest,

  /// The workload group query execution timeout.
  final pulumi.Input<int?>? queryExecutionTimeout,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The name of the workload group.
  final pulumi.Input<String?>? workloadGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'importance': ?importance,
      'maxResourcePercent': maxResourcePercent,
      'maxResourcePercentPerRequest': ?maxResourcePercentPerRequest,
      'minResourcePercent': minResourcePercent,
      'minResourcePercentPerRequest': minResourcePercentPerRequest,
      'queryExecutionTimeout': ?queryExecutionTimeout,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'workloadGroupName': ?workloadGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      importance: pulumi.decodeOptionalInput(
        map['importance'],
        pulumi.decodeString,
      ),
      maxResourcePercent: pulumi.decodeInput(
        map['maxResourcePercent'],
        pulumi.decodeInt,
      ),
      maxResourcePercentPerRequest: pulumi.decodeOptionalInput(
        map['maxResourcePercentPerRequest'],
        pulumi.decodeNumber,
      ),
      minResourcePercent: pulumi.decodeInput(
        map['minResourcePercent'],
        pulumi.decodeInt,
      ),
      minResourcePercentPerRequest: pulumi.decodeInput(
        map['minResourcePercentPerRequest'],
        pulumi.decodeNumber,
      ),
      queryExecutionTimeout: pulumi.decodeOptionalInput(
        map['queryExecutionTimeout'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      workloadGroupName: pulumi.decodeOptionalInput(
        map['workloadGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
