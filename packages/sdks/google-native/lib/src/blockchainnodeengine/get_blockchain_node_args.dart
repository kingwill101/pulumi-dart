// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_blockchainnodeengine_v1_get_blockchain_node_args_doc}
/// Arguments for getBlockchainNode.
/// {@endtemplate}
/// {@macro pulumi_blockchainnodeengine_v1_get_blockchain_node_args_doc}
class const GetBlockchainNodeArgs({
  required final pulumi.Input<String> blockchainNodeId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockchainNodeId': blockchainNodeId,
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
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
