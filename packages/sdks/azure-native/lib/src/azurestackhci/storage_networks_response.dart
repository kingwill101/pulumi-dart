// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_adapter_ipinfo_response.dart';

/// The StorageNetworks of a cluster.
class const StorageNetworksResponse({
  /// Name of the storage network.
  final pulumi.Input<String?>? name,

  /// Name of the storage network adapter.
  final pulumi.Input<String?>? networkAdapterName,

  /// List of Storage adapter physical nodes config to deploy AzureStackHCI Cluster.
  final pulumi.Input<List<StorageAdapterIPInfoResponse>?>? storageAdapterIPInfo,

  /// ID specified for the VLAN storage network. This setting is applied to the network interfaces that route the storage and VM migration traffic.
  final pulumi.Input<String?>? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'networkAdapterName': ?networkAdapterName,
      'storageAdapterIPInfo':
          ?pulumi.Input.mapOptionalInputValue<
            List<StorageAdapterIPInfoResponse>,
            List<Map<String, dynamic>>
          >(
            storageAdapterIPInfo,
            (value) =>
                pulumi.Input.encodeList<
                  StorageAdapterIPInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkAdapterName: pulumi.decodeOptionalInput(
        map['networkAdapterName'],
        pulumi.decodeString,
      ),
      storageAdapterIPInfo: pulumi.decodeOptionalInput(
        map['storageAdapterIPInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          StorageAdapterIPInfoResponse.fromMap,
        ),
      ),
      vlanId: pulumi.decodeOptionalInput(map['vlanId'], pulumi.decodeString),
    );
  }
}
