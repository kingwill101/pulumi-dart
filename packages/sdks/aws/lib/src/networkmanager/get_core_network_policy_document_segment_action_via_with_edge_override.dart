// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCoreNetworkPolicyDocumentSegmentActionViaWithEdgeOverride({
  /// List of lists of strings. The list of edges associated with the network function group.
  final pulumi.Input<List<List<String>>?>? edgeSets,

  /// Preferred edge to use.
  final pulumi.Input<String?>? useEdge,

  /// Preferred edge to use.
  final pulumi.Input<String?>? useEdgeLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeSets': ?edgeSets,
      'useEdge': ?useEdge,
      'useEdgeLocation': ?useEdgeLocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeSets: pulumi.decodeOptionalInput(
        map['edgeSets'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      useEdge: pulumi.decodeOptionalInput(map['useEdge'], pulumi.decodeString),
      useEdgeLocation: pulumi.decodeOptionalInput(
        map['useEdgeLocation'],
        pulumi.decodeString,
      ),
    );
  }
}
