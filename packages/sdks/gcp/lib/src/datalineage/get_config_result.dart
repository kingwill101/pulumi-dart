// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_config_ingestion.dart';

/// Result data returned by getConfig.
class const GetConfigResult({
  final String? deletionPolicy,
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetConfigIngestion>? ingestions,
  final String? location,
  final String? name,
  final String? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'etag': ?etag,
      'id': ?id,
      'ingestions': ?switch (ingestions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetConfigIngestion, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ingestions: pulumi.decodeOptional(
        map['ingestions'],
        (value) => pulumi.decodeObjectList(value, GetConfigIngestion.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
    );
  }
}
