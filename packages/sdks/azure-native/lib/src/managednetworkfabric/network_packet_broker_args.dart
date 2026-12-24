// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_network_packet_broker_args_doc}
/// The set of arguments for NetworkPacketBroker.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_network_packet_broker_args_doc}
class const NetworkPacketBrokerArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// ARM resource ID of the Network Fabric.
  required final pulumi.Input<String> networkFabricId,

  /// Name of the Network Packet Broker.
  final pulumi.Input<String?>? networkPacketBrokerName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'networkFabricId': networkFabricId,
      'networkPacketBrokerName': ?networkPacketBrokerName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkFabricId: pulumi.decodeInput(
        map['networkFabricId'],
        pulumi.decodeString,
      ),
      networkPacketBrokerName: pulumi.decodeOptionalInput(
        map['networkPacketBrokerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
