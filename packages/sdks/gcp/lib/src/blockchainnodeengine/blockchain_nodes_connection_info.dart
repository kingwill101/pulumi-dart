// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blockchain_nodes_connection_info_endpoint_info.dart';

class const BlockchainNodesConnectionInfo({
  /// (Output)
  /// The endpoint information through which to interact with a blockchain node.
  /// Structure is documented below.
  final pulumi.Input<List<BlockchainNodesConnectionInfoEndpointInfo>?>?
  endpointInfos,

  /// (Output)
  /// A service attachment that exposes a node, and has the following format: projects/{project}/regions/{region}/serviceAttachments/{service_attachment_name}
  final pulumi.Input<String?>? serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<BlockchainNodesConnectionInfoEndpointInfo>,
            List<Map<String, dynamic>>
          >(
            endpointInfos,
            (value) =>
                pulumi.Input.encodeList<
                  BlockchainNodesConnectionInfoEndpointInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAttachment': ?serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointInfos: pulumi.decodeOptionalInput(
        map['endpointInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          BlockchainNodesConnectionInfoEndpointInfo.fromMap,
        ),
      ),
      serviceAttachment: pulumi.decodeOptionalInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
