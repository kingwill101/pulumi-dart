// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPlacementGroup.
class const GetPlacementGroupResult({
  /// (int) Unique ID of the Placement Group.
  final int? id,

  /// (map) User-defined labels (key-value pairs)
  final Map<String, String>? labels,
  final bool? mostRecent,

  /// (string) Name of the Placement Group.
  final String? name,
  final List<int>? servers,

  /// (string) Type of the Placement Group.
  final String? type,
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'labels': ?labels,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'servers': ?servers,
      'type': ?type,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      servers: pulumi.decodeOptional(
        map['servers'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
