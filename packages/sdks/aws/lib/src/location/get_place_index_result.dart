// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_place_index_data_source_configuration.dart';

/// Result data returned by getPlaceIndex.
class const GetPlaceIndexResult({
  /// Timestamp for when the place index resource was created in ISO 8601 format.
  final String? createTime,

  /// Data provider of geospatial data.
  final String? dataSource,

  /// List of configurations that specify data storage option for requesting Places.
  final List<GetPlaceIndexDataSourceConfiguration>? dataSourceConfigurations,

  /// Optional description for the place index resource.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN for the place index resource.
  final String? indexArn,
  final String? indexName,
  final String? region,

  /// Key-value map of resource tags for the place index.
  final Map<String, String>? tags,

  /// Timestamp for when the place index resource was last updated in ISO 8601 format.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dataSource': ?dataSource,
      'dataSourceConfigurations': ?switch (dataSourceConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPlaceIndexDataSourceConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'id': ?id,
      'indexArn': ?indexArn,
      'indexName': ?indexName,
      'region': ?region,
      'tags': ?tags,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataSource: pulumi.decodeOptional(map['dataSource'], pulumi.decodeString),
      dataSourceConfigurations: pulumi.decodeOptional(
        map['dataSourceConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPlaceIndexDataSourceConfiguration.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      indexArn: pulumi.decodeOptional(map['indexArn'], pulumi.decodeString),
      indexName: pulumi.decodeOptional(map['indexName'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
