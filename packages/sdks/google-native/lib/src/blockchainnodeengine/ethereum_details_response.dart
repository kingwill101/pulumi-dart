// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ethereum_endpoints_response.dart';
import 'geth_details_response.dart';

/// Ethereum-specific blockchain node details.
class const EthereumDetailsResponse({
  /// Ethereum-specific endpoint information.
  required final pulumi.Input<EthereumEndpointsResponse> additionalEndpoints,

  /// Immutable. Enables JSON-RPC access to functions in the `admin` namespace. Defaults to `false`.
  required final pulumi.Input<bool> apiEnableAdmin,

  /// Immutable. Enables JSON-RPC access to functions in the `debug` namespace. Defaults to `false`.
  required final pulumi.Input<bool> apiEnableDebug,

  /// An Ethereum address which the beacon client will send fee rewards to if no recipient is configured in the validator client. See https://lighthouse-book.sigmaprime.io/suggested-fee-recipient.html or https://docs.prylabs.network/docs/execution-node/fee-recipient for examples of how this is used. Note that while this is often described as "suggested", as we run the execution node we can trust the execution node, and therefore this is considered enforced.
  required final pulumi.Input<String> beaconFeeRecipient,

  /// Immutable. The consensus client.
  required final pulumi.Input<String> consensusClient,

  /// Immutable. The execution client
  required final pulumi.Input<String> executionClient,

  /// Details for the Geth execution client.
  required final pulumi.Input<GethDetailsResponse> gethDetails,

  /// Immutable. The Ethereum environment being accessed.
  required final pulumi.Input<String> network,

  /// Immutable. The type of Ethereum node.
  required final pulumi.Input<String> nodeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEndpoints':
          pulumi.Input.mapInputValue<
            EthereumEndpointsResponse,
            Map<String, dynamic>
          >(additionalEndpoints, (value) => value.toMap()),
      'apiEnableAdmin': apiEnableAdmin,
      'apiEnableDebug': apiEnableDebug,
      'beaconFeeRecipient': beaconFeeRecipient,
      'consensusClient': consensusClient,
      'executionClient': executionClient,
      'gethDetails':
          pulumi.Input.mapInputValue<GethDetailsResponse, Map<String, dynamic>>(
            gethDetails,
            (value) => value.toMap(),
          ),
      'network': network,
      'nodeType': nodeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalEndpoints: pulumi.decodeObjectInput(
        map['additionalEndpoints'],
        EthereumEndpointsResponse.fromMap,
      ),
      apiEnableAdmin: pulumi.decodeInput(
        map['apiEnableAdmin'],
        pulumi.decodeBool,
      ),
      apiEnableDebug: pulumi.decodeInput(
        map['apiEnableDebug'],
        pulumi.decodeBool,
      ),
      beaconFeeRecipient: pulumi.decodeInput(
        map['beaconFeeRecipient'],
        pulumi.decodeString,
      ),
      consensusClient: pulumi.decodeInput(
        map['consensusClient'],
        pulumi.decodeString,
      ),
      executionClient: pulumi.decodeInput(
        map['executionClient'],
        pulumi.decodeString,
      ),
      gethDetails: pulumi.decodeObjectInput(
        map['gethDetails'],
        GethDetailsResponse.fromMap,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      nodeType: pulumi.decodeInput(map['nodeType'], pulumi.decodeString),
    );
  }
}
