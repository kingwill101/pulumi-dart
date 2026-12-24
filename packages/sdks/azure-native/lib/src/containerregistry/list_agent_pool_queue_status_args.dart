// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_list_agent_pool_queue_status_args_doc}
/// Arguments for listAgentPoolQueueStatus.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_list_agent_pool_queue_status_args_doc}
class const ListAgentPoolQueueStatusArgs({
  /// The name of the agent pool.
  required final pulumi.Input<String> agentPoolName,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPoolName': agentPoolName,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPoolName: pulumi.decodeInput(
        map['agentPoolName'],
        pulumi.decodeString,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
