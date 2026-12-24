// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_machinelearning_workspace_network_outbound_rule_fqdn_workspace_network_outbound_rule_fqdn_args_doc}
/// The set of arguments for WorkspaceNetworkOutboundRuleFqdn.
/// {@endtemplate}
/// {@macro pulumi_machinelearning_workspace_network_outbound_rule_fqdn_workspace_network_outbound_rule_fqdn_args_doc}
class const WorkspaceNetworkOutboundRuleFqdnArgs({
  /// Specifies the fully qualified domain name to allow for outbound traffic.
  required final pulumi.Input<String> destinationFqdn,

  /// Specifies the name of the Machine Learning Workspace FQDN Network Outbound Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Machine Learning Workspace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationFqdn': destinationFqdn,
      'name': ?name,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationFqdn: pulumi.decodeInput(
        map['destinationFqdn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
