// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_sync_agent_args_doc}
/// Arguments for getSyncAgent.
/// {@endtemplate}
/// {@macro pulumi_sql_get_sync_agent_args_doc}
class const GetSyncAgentArgs({
  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server on which the sync agent is hosted.
  required final pulumi.Input<String> serverName,

  /// The name of the sync agent.
  required final pulumi.Input<String> syncAgentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'syncAgentName': syncAgentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      syncAgentName: pulumi.decodeInput(
        map['syncAgentName'],
        pulumi.decodeString,
      ),
    );
  }
}
