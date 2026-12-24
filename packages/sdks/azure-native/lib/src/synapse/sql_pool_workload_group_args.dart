// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_sql_pool_workload_group_args_doc}
/// The set of arguments for SqlPoolWorkloadGroup.
/// {@endtemplate}
/// {@macro pulumi_synapse_sql_pool_workload_group_args_doc}
class const SqlPoolWorkloadGroupArgs({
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

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SQL pool name
  required final pulumi.Input<String> sqlPoolName,

  /// The name of the workload group.
  final pulumi.Input<String?>? workloadGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'importance': ?importance,
      'maxResourcePercent': maxResourcePercent,
      'maxResourcePercentPerRequest': ?maxResourcePercentPerRequest,
      'minResourcePercent': minResourcePercent,
      'minResourcePercentPerRequest': minResourcePercentPerRequest,
      'queryExecutionTimeout': ?queryExecutionTimeout,
      'resourceGroupName': resourceGroupName,
      'sqlPoolName': sqlPoolName,
      'workloadGroupName': ?workloadGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      sqlPoolName: pulumi.decodeInput(map['sqlPoolName'], pulumi.decodeString),
      workloadGroupName: pulumi.decodeOptionalInput(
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
