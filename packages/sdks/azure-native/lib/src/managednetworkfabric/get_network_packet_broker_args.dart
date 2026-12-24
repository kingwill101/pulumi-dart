// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_packet_broker_args_doc}
/// Arguments for getNetworkPacketBroker.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_packet_broker_args_doc}
class const GetNetworkPacketBrokerArgs({
  /// Name of the Network Packet Broker.
  required final pulumi.Input<String> networkPacketBrokerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkPacketBrokerName': networkPacketBrokerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkPacketBrokerName: pulumi.decodeInput(
        map['networkPacketBrokerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
