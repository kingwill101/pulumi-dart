// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCoreNetworkSegment({
  /// AWS regions where the edges are located.
  required final pulumi.Input<List<String>> edgeLocations,

  /// Name of the core network segment.
  required final pulumi.Input<String> name,

  /// Shared segments of the core network.
  required final pulumi.Input<List<String>> sharedSegments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeLocations': edgeLocations,
      'name': name,
      'sharedSegments': sharedSegments,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeLocations: pulumi.decodeInput(
        map['edgeLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sharedSegments: pulumi.decodeInput(
        map['sharedSegments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
