// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_azure_firewall_args_doc}
/// Arguments for getAzureFirewall.
/// {@endtemplate}
/// {@macro pulumi_network_get_azure_firewall_args_doc}
class const GetAzureFirewallArgs({
  /// The name of the Azure Firewall.
  required final pulumi.Input<String> azureFirewallName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureFirewallName': azureFirewallName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureFirewallName: pulumi.decodeInput(
        map['azureFirewallName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
