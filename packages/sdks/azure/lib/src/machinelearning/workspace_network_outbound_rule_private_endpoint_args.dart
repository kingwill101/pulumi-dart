// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearning_workspace_network_outbound_rule_private_endpoint_workspace_network_outbound_rule_private_endpoint_args_doc}
/// The set of arguments for WorkspaceNetworkOutboundRulePrivateEndpoint.
/// {@endtemplate}
/// {@macro pulumi_machinelearning_workspace_network_outbound_rule_private_endpoint_workspace_network_outbound_rule_private_endpoint_args_doc}
class const WorkspaceNetworkOutboundRulePrivateEndpointArgs({
  /// Specifies the name of the Machine Learning Workspace Network Outbound Rule Private Endpoint. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the Service Resource ID to connect. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Supported service resources: **Key Vault**, **Storage Account**, **Machine Learning Workspace**, **Redis**.
  required final pulumi.Input<String> serviceResourceId,

  /// Whether to enable an additional private endpoint to be used by jobs running on Spark. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? sparkEnabled,

  /// Specifies the Sub Resource of the service resource to connect to. Possible values are `vault`,`amlworkspace`,`blob`,`table`,`queue`,`file`,`web`,`dfs`, `redisCache`. Changing this forces a new resource to be created.
  ///
  /// | Service                    | Sub Resource Type                         |
  /// |----------------------------|-------------------------------------------|
  /// | Machine Learning Workspace | `amlworkspace`                            |
  /// | Redis                      | `redisCache`                              |
  /// | Storage Account            | `blob`,`table`,`queue`,`file`,`web`,`dfs` |
  /// | Key Vault                  | `vault`                                   |
  required final pulumi.Input<String> subResourceTarget,

  /// Specifies the ID of the Machine Learning Workspace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'serviceResourceId': serviceResourceId,
      'sparkEnabled': ?sparkEnabled,
      'subResourceTarget': subResourceTarget,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serviceResourceId: pulumi.decodeInput(
        map['serviceResourceId'],
        pulumi.decodeString,
      ),
      sparkEnabled: pulumi.decodeOptionalInput(
        map['sparkEnabled'],
        pulumi.decodeBool,
      ),
      subResourceTarget: pulumi.decodeInput(
        map['subResourceTarget'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
