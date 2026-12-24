// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_hub_ip_configuration_args_doc}
/// Arguments for getVirtualHubIpConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_hub_ip_configuration_args_doc}
class const GetVirtualHubIpConfigurationArgs({
  /// The name of the ipconfig.
  required final pulumi.Input<String> ipConfigName,

  /// The resource group name of the VirtualHub.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VirtualHub.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipConfigName': ipConfigName,
      'resourceGroupName': resourceGroupName,
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipConfigName: pulumi.decodeInput(
        map['ipConfigName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
