// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'blockchain_nodes_connection_info.dart';
import 'blockchain_nodes_ethereum_details.dart';

/// Input properties used for looking up and filtering BlockchainNodes resources.
class const BlockchainNodesState({
  /// ID of the requesting object.
  final pulumi.Input<String?>? blockchainNodeId,

  /// User-provided key-value pairs
  /// Possible values are: `ETHEREUM`.
  final pulumi.Input<String?>? blockchainType,

  /// The connection information through which to interact with a blockchain node.
  /// Structure is documented below.
  final pulumi.Input<List<BlockchainNodesConnectionInfo>?>? connectionInfos,

  /// The timestamp at which the blockchain node was first created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// User-provided key-value pairs
  /// Structure is documented below.
  final pulumi.Input<BlockchainNodesEthereumDetails?>? ethereumDetails,

  /// User-provided key-value pairs
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Location of Blockchain Node being created.
  final pulumi.Input<String?>? location,

  /// The fully qualified name of the blockchain node. e.g. projects/my-project/locations/us-central1/blockchainNodes/my-node.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The timestamp at which the blockchain node was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockchainNodeId': ?blockchainNodeId,
      'blockchainType': ?blockchainType,
      'connectionInfos':
          ?pulumi.Input.mapOptionalInputValue<
            List<BlockchainNodesConnectionInfo>,
            List<Map<String, dynamic>>
          >(
            connectionInfos,
            (value) =>
                pulumi.Input.encodeList<
                  BlockchainNodesConnectionInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'ethereumDetails':
          ?pulumi.Input.mapOptionalInputValue<
            BlockchainNodesEthereumDetails,
            Map<String, dynamic>
          >(ethereumDetails, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockchainNodeId: pulumi.decodeOptionalInput(
        map['blockchainNodeId'],
        pulumi.decodeString,
      ),
      blockchainType: pulumi.decodeOptionalInput(
        map['blockchainType'],
        pulumi.decodeString,
      ),
      connectionInfos: pulumi.decodeOptionalInput(
        map['connectionInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          BlockchainNodesConnectionInfo.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ethereumDetails: pulumi.decodeOptionalObjectInput(
        map['ethereumDetails'],
        BlockchainNodesEthereumDetails.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
