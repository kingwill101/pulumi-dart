// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_map_configuration.dart';

/// Result data returned by getMap.
class const GetMapResult({
  /// List of configurations that specify the map tile style selected from a partner data provider.
  final List<GetMapConfiguration>? configurations,

  /// Timestamp for when the map resource was created in ISO 8601 format.
  final String? createTime,

  /// Optional description for the map resource.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN for the map resource.
  final String? mapArn,
  final String? mapName,
  final String? region,

  /// Key-value map of resource tags for the map.
  final Map<String, String>? tags,

  /// Timestamp for when the map resource was last updated in ISO 8601 format.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurations': ?switch (configurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMapConfiguration, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'createTime': ?createTime,
      'description': ?description,
      'id': ?id,
      'mapArn': ?mapArn,
      'mapName': ?mapName,
      'region': ?region,
      'tags': ?tags,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurations: pulumi.decodeOptional(
        map['configurations'],
        (value) => pulumi.decodeObjectList(value, GetMapConfiguration.fromMap),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mapArn: pulumi.decodeOptional(map['mapArn'], pulumi.decodeString),
      mapName: pulumi.decodeOptional(map['mapName'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
