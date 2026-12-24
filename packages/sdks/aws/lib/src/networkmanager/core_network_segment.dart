// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CoreNetworkSegment({
  /// Regions where the edges are located.
  final pulumi.Input<List<String>?>? edgeLocations,

  /// Name of a core network segment.
  final pulumi.Input<String?>? name,

  /// Shared segments of a core network.
  final pulumi.Input<List<String>?>? sharedSegments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeLocations': ?edgeLocations,
      'name': ?name,
      'sharedSegments': ?sharedSegments,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeLocations: pulumi.decodeOptionalInput(
        map['edgeLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sharedSegments: pulumi.decodeOptionalInput(
        map['sharedSegments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
