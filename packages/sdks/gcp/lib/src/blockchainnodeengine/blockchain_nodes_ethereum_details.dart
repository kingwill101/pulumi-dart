// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blockchain_nodes_ethereum_details_additional_endpoint.dart';
import 'blockchain_nodes_ethereum_details_geth_details.dart';
import 'blockchain_nodes_ethereum_details_validator_config.dart';

class const BlockchainNodesEthereumDetails({
  /// (Output)
  /// User-provided key-value pairs
  /// Structure is documented below.
  final pulumi.Input<List<BlockchainNodesEthereumDetailsAdditionalEndpoint>?>?
  additionalEndpoints,

  /// Enables JSON-RPC access to functions in the admin namespace. Defaults to false.
  final pulumi.Input<bool?>? apiEnableAdmin,

  /// Enables JSON-RPC access to functions in the debug namespace. Defaults to false.
  final pulumi.Input<bool?>? apiEnableDebug,

  /// The consensus client
  /// Possible values are: `CONSENSUS_CLIENT_UNSPECIFIED`, `LIGHTHOUSE`.
  final pulumi.Input<String?>? consensusClient,

  /// The execution client
  /// Possible values are: `EXECUTION_CLIENT_UNSPECIFIED`, `GETH`, `ERIGON`.
  final pulumi.Input<String?>? executionClient,

  /// User-provided key-value pairs
  /// Structure is documented below.
  final pulumi.Input<BlockchainNodesEthereumDetailsGethDetails?>? gethDetails,

  /// The Ethereum environment being accessed.
  /// Possible values are: `MAINNET`, `TESTNET_GOERLI_PRATER`, `TESTNET_SEPOLIA`.
  final pulumi.Input<String?>? network,

  /// The type of Ethereum node.
  /// Possible values are: `LIGHT`, `FULL`, `ARCHIVE`.
  final pulumi.Input<String?>? nodeType,

  /// Configuration for validator-related parameters on the beacon client, and for any managed validator client.
  /// Structure is documented below.
  final pulumi.Input<BlockchainNodesEthereumDetailsValidatorConfig?>?
  validatorConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<BlockchainNodesEthereumDetailsAdditionalEndpoint>,
            List<Map<String, dynamic>>
          >(
            additionalEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  BlockchainNodesEthereumDetailsAdditionalEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'apiEnableAdmin': ?apiEnableAdmin,
      'apiEnableDebug': ?apiEnableDebug,
      'consensusClient': ?consensusClient,
      'executionClient': ?executionClient,
      'gethDetails':
          ?pulumi.Input.mapOptionalInputValue<
            BlockchainNodesEthereumDetailsGethDetails,
            Map<String, dynamic>
          >(gethDetails, (value) => value.toMap()),
      'network': ?network,
      'nodeType': ?nodeType,
      'validatorConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BlockchainNodesEthereumDetailsValidatorConfig,
            Map<String, dynamic>
          >(validatorConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalEndpoints: pulumi.decodeOptionalInput(
        map['additionalEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          BlockchainNodesEthereumDetailsAdditionalEndpoint.fromMap,
        ),
      ),
      apiEnableAdmin: pulumi.decodeOptionalInput(
        map['apiEnableAdmin'],
        pulumi.decodeBool,
      ),
      apiEnableDebug: pulumi.decodeOptionalInput(
        map['apiEnableDebug'],
        pulumi.decodeBool,
      ),
      consensusClient: pulumi.decodeOptionalInput(
        map['consensusClient'],
        pulumi.decodeString,
      ),
      executionClient: pulumi.decodeOptionalInput(
        map['executionClient'],
        pulumi.decodeString,
      ),
      gethDetails: pulumi.decodeOptionalObjectInput(
        map['gethDetails'],
        BlockchainNodesEthereumDetailsGethDetails.fromMap,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      nodeType: pulumi.decodeOptionalInput(
        map['nodeType'],
        pulumi.decodeString,
      ),
      validatorConfig: pulumi.decodeOptionalObjectInput(
        map['validatorConfig'],
        BlockchainNodesEthereumDetailsValidatorConfig.fromMap,
      ),
    );
  }
}
