// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_target.dart';

/// {@template pulumi_sql_job_target_group_args_doc}
/// The set of arguments for JobTargetGroup.
/// {@endtemplate}
/// {@macro pulumi_sql_job_target_group_args_doc}
class const JobTargetGroupArgs({
  /// The name of the job agent.
  required final pulumi.Input<String> jobAgentName,

  /// Members of the target group.
  required final pulumi.Input<List<JobTarget>> members,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The name of the target group.
  final pulumi.Input<String?>? targetGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobAgentName': jobAgentName,
      'members':
          pulumi
              .Input.mapInputValue<List<JobTarget>, List<Map<String, dynamic>>>(
            members,
            (value) => pulumi.Input.encodeList<JobTarget, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'targetGroupName': ?targetGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobAgentName: pulumi.decodeInput(
        map['jobAgentName'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeInput(
        map['members'],
        (value) => pulumi.decodeObjectList(value, JobTarget.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      targetGroupName: pulumi.decodeOptionalInput(
        map['targetGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
