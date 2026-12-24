// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_selected_configurations.dart';

/// {@template pulumi_hdinsight_extension_azure_monitor_agent_status_args_doc}
/// The set of arguments for ExtensionAzureMonitorAgentStatus.
/// {@endtemplate}
/// {@macro pulumi_hdinsight_extension_azure_monitor_agent_status_args_doc}
class const ExtensionAzureMonitorAgentStatusArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// The Log Analytics workspace key.
  final pulumi.Input<String?>? primaryKey,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The selected configurations.
  final pulumi.Input<AzureMonitorSelectedConfigurations?>?
  selectedConfigurations,

  /// The Log Analytics workspace ID.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'primaryKey': ?primaryKey,
      'resourceGroupName': resourceGroupName,
      'selectedConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            AzureMonitorSelectedConfigurations,
            Map<String, dynamic>
          >(selectedConfigurations, (value) => value.toMap()),
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      selectedConfigurations: pulumi.decodeOptionalObjectInput(
        map['selectedConfigurations'],
        AzureMonitorSelectedConfigurations.fromMap,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
