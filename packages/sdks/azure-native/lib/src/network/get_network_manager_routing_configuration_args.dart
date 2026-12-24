// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_manager_routing_configuration_args_doc}
/// Arguments for getNetworkManagerRoutingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_manager_routing_configuration_args_doc}
class const GetNetworkManagerRoutingConfigurationArgs({
  /// The name of the network manager Routing Configuration.
  required final pulumi.Input<String> configurationName,

  /// The name of the network manager.
  required final pulumi.Input<String> networkManagerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationName': configurationName,
      'networkManagerName': networkManagerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationName: pulumi.decodeInput(
        map['configurationName'],
        pulumi.decodeString,
      ),
      networkManagerName: pulumi.decodeInput(
        map['networkManagerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
