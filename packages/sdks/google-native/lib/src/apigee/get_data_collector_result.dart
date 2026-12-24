// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDataCollector.
class const GetDataCollectorResult({
  /// The time at which the data collector was created in milliseconds since the epoch.
  final String? createdAt,

  /// A description of the data collector.
  final String? description,

  /// The time at which the Data Collector was last updated in milliseconds since the epoch.
  final String? lastModifiedAt,

  /// ID of the data collector. Must begin with `dc_`.
  final String? name,

  /// Immutable. The type of data this data collector will collect.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'description': ?description,
      'lastModifiedAt': ?lastModifiedAt,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      lastModifiedAt: pulumi.decodeOptional(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
