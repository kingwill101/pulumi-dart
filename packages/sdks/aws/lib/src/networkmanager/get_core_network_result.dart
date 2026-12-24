// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_core_network_edge.dart';
import 'get_core_network_network_function_group.dart';
import 'get_core_network_segment.dart';

/// Result data returned by getCoreNetwork.
class const GetCoreNetworkResult({
  /// ARN of the core network.
  final String? arn,
  final String? coreNetworkId,

  /// Time stamp when the core network was created.
  final String? createdAt,

  /// Description of the core network.
  final String? description,

  /// Edges within a core network. See `edges` Block for details.
  final List<GetCoreNetworkEdge>? edges,

  /// ID of the global network that the core network is a part of.
  final String? globalNetworkId,

  /// Network function groups associated with the core network. See `networkFunctionGroups` Block for details.
  final List<GetCoreNetworkNetworkFunctionGroup>? networkFunctionGroups,

  /// Segments associated with the network function group. See `network_function_groups.segments` Block for details.
  final List<GetCoreNetworkSegment>? segments,

  /// Current state of the core network.
  final String? state,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'coreNetworkId': ?coreNetworkId,
      'createdAt': ?createdAt,
      'description': ?description,
      'edges': ?switch (edges) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetCoreNetworkEdge, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'globalNetworkId': ?globalNetworkId,
      'networkFunctionGroups': ?switch (networkFunctionGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCoreNetworkNetworkFunctionGroup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'segments': ?switch (segments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetCoreNetworkSegment, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      coreNetworkId: pulumi.decodeOptional(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      edges: pulumi.decodeOptional(
        map['edges'],
        (value) => pulumi.decodeObjectList(value, GetCoreNetworkEdge.fromMap),
      ),
      globalNetworkId: pulumi.decodeOptional(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      networkFunctionGroups: pulumi.decodeOptional(
        map['networkFunctionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCoreNetworkNetworkFunctionGroup.fromMap,
        ),
      ),
      segments: pulumi.decodeOptional(
        map['segments'],
        (value) =>
            pulumi.decodeObjectList(value, GetCoreNetworkSegment.fromMap),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
