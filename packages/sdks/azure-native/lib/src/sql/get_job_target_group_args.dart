// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_job_target_group_args_doc}
/// Arguments for getJobTargetGroup.
/// {@endtemplate}
/// {@macro pulumi_sql_get_job_target_group_args_doc}
class const GetJobTargetGroupArgs({
  /// The name of the job agent.
  required final pulumi.Input<String> jobAgentName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The name of the target group.
  required final pulumi.Input<String> targetGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobAgentName': jobAgentName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'targetGroupName': targetGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobAgentName: pulumi.decodeInput(
        map['jobAgentName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      targetGroupName: pulumi.decodeInput(
        map['targetGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
