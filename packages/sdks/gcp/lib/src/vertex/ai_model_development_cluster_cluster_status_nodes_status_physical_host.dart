// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiModelDevelopmentClusterClusterStatusNodesStatusPhysicalHost({
  /// (Output)
  /// Name of the block.
  final pulumi.Input<String?>? blockId,

  /// (Output)
  /// Name of the physical cluster.
  final pulumi.Input<String?>? clusterName,

  /// (Output)
  /// Name of the host.
  final pulumi.Input<String?>? hostId,

  /// (Output)
  /// Name of the sub-block.
  final pulumi.Input<String?>? subblockId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockId': ?blockId,
      'clusterName': ?clusterName,
      'hostId': ?hostId,
      'subblockId': ?subblockId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockId: pulumi.decodeOptionalInput(map['blockId'], pulumi.decodeString),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      hostId: pulumi.decodeOptionalInput(map['hostId'], pulumi.decodeString),
      subblockId: pulumi.decodeOptionalInput(
        map['subblockId'],
        pulumi.decodeString,
      ),
    );
  }
}
