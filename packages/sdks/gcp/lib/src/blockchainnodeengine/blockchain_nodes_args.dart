// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blockchain_nodes_ethereum_details.dart';

/// {@template pulumi_blockchainnodeengine_blockchain_nodes_blockchain_nodes_args_doc}
/// The set of arguments for BlockchainNodes.
/// {@endtemplate}
/// {@macro pulumi_blockchainnodeengine_blockchain_nodes_blockchain_nodes_args_doc}
class const BlockchainNodesArgs({
  /// ID of the requesting object.
  required final pulumi.Input<String> blockchainNodeId,

  /// User-provided key-value pairs
  /// Possible values are: `ETHEREUM`.
  final pulumi.Input<String?>? blockchainType,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-provided key-value pairs
  /// Structure is documented below.
  final pulumi.Input<BlockchainNodesEthereumDetails?>? ethereumDetails,

  /// User-provided key-value pairs
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Location of Blockchain Node being created.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockchainNodeId': blockchainNodeId,
      'blockchainType': ?blockchainType,
      'deletionPolicy': ?deletionPolicy,
      'ethereumDetails':
          ?pulumi.Input.mapOptionalInputValue<
            BlockchainNodesEthereumDetails,
            Map<String, dynamic>
          >(ethereumDetails, (value) => value.toMap()),
      'labels': ?labels,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockchainNodeId: pulumi.decodeInput(
        map['blockchainNodeId'],
        pulumi.decodeString,
      ),
      blockchainType: pulumi.decodeOptionalInput(
        map['blockchainType'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      ethereumDetails: pulumi.decodeOptionalObjectInput(
        map['ethereumDetails'],
        BlockchainNodesEthereumDetails.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
