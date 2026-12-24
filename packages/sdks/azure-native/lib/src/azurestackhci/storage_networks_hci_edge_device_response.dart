// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_adapter_ipinfo_hci_edge_device_response.dart';

/// The StorageNetworks of a cluster.
class const StorageNetworksHciEdgeDeviceResponse({
  /// Name of the storage network.
  required final pulumi.Input<String> name,

  /// Name of the storage network adapter.
  required final pulumi.Input<String> networkAdapterName,

  /// List of Storage adapter physical nodes config to deploy AzureStackHCI Cluster.
  required final pulumi.Input<List<StorageAdapterIPInfoHciEdgeDeviceResponse>>
  storageAdapterIPInfo,

  /// ID specified for the VLAN storage network. This setting is applied to the network interfaces that route the storage and VM migration traffic.
  required final pulumi.Input<String> storageVlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'networkAdapterName': networkAdapterName,
      'storageAdapterIPInfo':
          pulumi.Input.mapInputValue<
            List<StorageAdapterIPInfoHciEdgeDeviceResponse>,
            List<Map<String, dynamic>>
          >(
            storageAdapterIPInfo,
            (value) =>
                pulumi.Input.encodeList<
                  StorageAdapterIPInfoHciEdgeDeviceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageVlanId': storageVlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkAdapterName: pulumi.decodeInput(
        map['networkAdapterName'],
        pulumi.decodeString,
      ),
      storageAdapterIPInfo: pulumi.decodeInput(
        map['storageAdapterIPInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          StorageAdapterIPInfoHciEdgeDeviceResponse.fromMap,
        ),
      ),
      storageVlanId: pulumi.decodeInput(
        map['storageVlanId'],
        pulumi.decodeString,
      ),
    );
  }
}
