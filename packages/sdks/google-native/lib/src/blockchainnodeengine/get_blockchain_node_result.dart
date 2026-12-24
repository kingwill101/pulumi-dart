// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_info_response.dart';
import 'ethereum_details_response.dart';

/// Result data returned by getBlockchainNode.
class const GetBlockchainNodeResult({
  /// Immutable. The blockchain type of the node.
  final String? blockchainType,

  /// The connection information used to interact with a blockchain node.
  final ConnectionInfoResponse? connectionInfo,

  /// The timestamp at which the blockchain node was first created.
  final String? createTime,

  /// Ethereum-specific blockchain node details.
  final EthereumDetailsResponse? ethereumDetails,

  /// User-provided key-value pairs.
  final Map<String, String>? labels,

  /// The fully qualified name of the blockchain node. e.g. `projects/my-project/locations/us-central1/blockchainNodes/my-node`.
  final String? name,

  /// Optional. When true, the node is only accessible via Private Service Connect; no public endpoints are exposed. Otherwise, the node is only accessible via public endpoints. See https://cloud.google.com/vpc/docs/private-service-connect.
  final bool? privateServiceConnectEnabled,

  /// A status representing the state of the node.
  final String? state,

  /// The timestamp at which the blockchain node was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockchainType': ?blockchainType,
      'connectionInfo': ?connectionInfo?.toMap(),
      'createTime': ?createTime,
      'ethereumDetails': ?ethereumDetails?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'privateServiceConnectEnabled': ?privateServiceConnectEnabled,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockchainType: pulumi.decodeOptional(
        map['blockchainType'],
        pulumi.decodeString,
      ),
      connectionInfo: pulumi.decodeNullableObject(
        map['connectionInfo'],
        ConnectionInfoResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      ethereumDetails: pulumi.decodeNullableObject(
        map['ethereumDetails'],
        EthereumDetailsResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateServiceConnectEnabled: pulumi.decodeOptional(
        map['privateServiceConnectEnabled'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
