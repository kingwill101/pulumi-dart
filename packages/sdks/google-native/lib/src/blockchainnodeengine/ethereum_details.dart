// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ethereum_details_consensus_client.dart';
import 'ethereum_details_execution_client.dart';
import 'ethereum_details_network.dart';
import 'ethereum_details_node_type.dart';
import 'geth_details.dart';

/// Ethereum-specific blockchain node details.
class const EthereumDetails({
  /// Immutable. Enables JSON-RPC access to functions in the `admin` namespace. Defaults to `false`.
  final pulumi.Input<bool?>? apiEnableAdmin,

  /// Immutable. Enables JSON-RPC access to functions in the `debug` namespace. Defaults to `false`.
  final pulumi.Input<bool?>? apiEnableDebug,

  /// An Ethereum address which the beacon client will send fee rewards to if no recipient is configured in the validator client. See https://lighthouse-book.sigmaprime.io/suggested-fee-recipient.html or https://docs.prylabs.network/docs/execution-node/fee-recipient for examples of how this is used. Note that while this is often described as "suggested", as we run the execution node we can trust the execution node, and therefore this is considered enforced.
  final pulumi.Input<String?>? beaconFeeRecipient,

  /// Immutable. The consensus client.
  final pulumi.Input<EthereumDetailsConsensusClient?>? consensusClient,

  /// Immutable. The execution client
  final pulumi.Input<EthereumDetailsExecutionClient?>? executionClient,

  /// Details for the Geth execution client.
  final pulumi.Input<GethDetails?>? gethDetails,

  /// Immutable. The Ethereum environment being accessed.
  final pulumi.Input<EthereumDetailsNetwork?>? network,

  /// Immutable. The type of Ethereum node.
  final pulumi.Input<EthereumDetailsNodeType?>? nodeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEnableAdmin': ?apiEnableAdmin,
      'apiEnableDebug': ?apiEnableDebug,
      'beaconFeeRecipient': ?beaconFeeRecipient,
      'consensusClient':
          ?pulumi.Input.mapOptionalInputValue<
            EthereumDetailsConsensusClient,
            String
          >(consensusClient, (value) => value.wireValue),
      'executionClient':
          ?pulumi.Input.mapOptionalInputValue<
            EthereumDetailsExecutionClient,
            String
          >(executionClient, (value) => value.wireValue),
      'gethDetails':
          ?pulumi.Input.mapOptionalInputValue<
            GethDetails,
            Map<String, dynamic>
          >(gethDetails, (value) => value.toMap()),
      'network':
          ?pulumi.Input.mapOptionalInputValue<EthereumDetailsNetwork, String>(
            network,
            (value) => value.wireValue,
          ),
      'nodeType':
          ?pulumi.Input.mapOptionalInputValue<EthereumDetailsNodeType, String>(
            nodeType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEnableAdmin: pulumi.decodeOptionalInput(
        map['apiEnableAdmin'],
        pulumi.decodeBool,
      ),
      apiEnableDebug: pulumi.decodeOptionalInput(
        map['apiEnableDebug'],
        pulumi.decodeBool,
      ),
      beaconFeeRecipient: pulumi.decodeOptionalInput(
        map['beaconFeeRecipient'],
        pulumi.decodeString,
      ),
      consensusClient: pulumi.decodeEnumOptionalInput(
        map['consensusClient'],
        EthereumDetailsConsensusClient.fromValue,
      ),
      executionClient: pulumi.decodeEnumOptionalInput(
        map['executionClient'],
        EthereumDetailsExecutionClient.fromValue,
      ),
      gethDetails: pulumi.decodeOptionalObjectInput(
        map['gethDetails'],
        GethDetails.fromMap,
      ),
      network: pulumi.decodeEnumOptionalInput(
        map['network'],
        EthereumDetailsNetwork.fromValue,
      ),
      nodeType: pulumi.decodeEnumOptionalInput(
        map['nodeType'],
        EthereumDetailsNodeType.fromValue,
      ),
    );
  }
}
