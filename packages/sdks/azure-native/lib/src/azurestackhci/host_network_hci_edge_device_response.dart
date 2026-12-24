// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'intents_hci_edge_device_response.dart';
import 'storage_networks_hci_edge_device_response.dart';

/// The HostNetwork of a cluster.
class const HostNetworkHciEdgeDeviceResponse({
  /// Optional parameter required only for 3 Nodes Switchless deployments. This allows users to specify IPs and Mask for Storage NICs when Network ATC is not assigning the IPs for storage automatically.
  required final pulumi.Input<bool> enableStorageAutoIp,

  /// The network intents assigned to the network reference pattern used for the deployment. Each intent will define its own name, traffic type, adapter names, and overrides as recommended by your OEM.
  required final pulumi.Input<List<IntentsHciEdgeDeviceResponse>> intents,

  /// Defines how the storage adapters between nodes are connected either switch or switch less.
  required final pulumi.Input<bool> storageConnectivitySwitchless,

  /// List of StorageNetworks config to deploy AzureStackHCI Cluster.
  required final pulumi.Input<List<StorageNetworksHciEdgeDeviceResponse>>
  storageNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableStorageAutoIp': enableStorageAutoIp,
      'intents':
          pulumi.Input.mapInputValue<
            List<IntentsHciEdgeDeviceResponse>,
            List<Map<String, dynamic>>
          >(
            intents,
            (value) =>
                pulumi.Input.encodeList<
                  IntentsHciEdgeDeviceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageConnectivitySwitchless': storageConnectivitySwitchless,
      'storageNetworks':
          pulumi.Input.mapInputValue<
            List<StorageNetworksHciEdgeDeviceResponse>,
            List<Map<String, dynamic>>
          >(
            storageNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  StorageNetworksHciEdgeDeviceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableStorageAutoIp: pulumi.decodeInput(
        map['enableStorageAutoIp'],
        pulumi.decodeBool,
      ),
      intents: pulumi.decodeInput(
        map['intents'],
        (value) => pulumi.decodeObjectList(
          value,
          IntentsHciEdgeDeviceResponse.fromMap,
        ),
      ),
      storageConnectivitySwitchless: pulumi.decodeInput(
        map['storageConnectivitySwitchless'],
        pulumi.decodeBool,
      ),
      storageNetworks: pulumi.decodeInput(
        map['storageNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          StorageNetworksHciEdgeDeviceResponse.fromMap,
        ),
      ),
    );
  }
}
