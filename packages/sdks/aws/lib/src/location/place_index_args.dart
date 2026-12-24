// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'place_index_data_source_configuration.dart';

/// {@template pulumi_location_place_index_place_index_args_doc}
/// The set of arguments for PlaceIndex.
/// {@endtemplate}
/// {@macro pulumi_location_place_index_place_index_args_doc}
class const PlaceIndexArgs({
  /// Geospatial data provider for the new place index.
  required final pulumi.Input<String> dataSource,

  /// Configuration block with the data storage option chosen for requesting Places. Detailed below.
  final pulumi.Input<PlaceIndexDataSourceConfiguration?>?
  dataSourceConfiguration,

  /// Optional description for the place index resource.
  final pulumi.Input<String?>? description,

  /// Name of the place index resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> indexName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the place index. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSource': dataSource,
      'dataSourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            PlaceIndexDataSourceConfiguration,
            Map<String, dynamic>
          >(dataSourceConfiguration, (value) => value.toMap()),
      'description': ?description,
      'indexName': indexName,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSource: pulumi.decodeInput(map['dataSource'], pulumi.decodeString),
      dataSourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['dataSourceConfiguration'],
        PlaceIndexDataSourceConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      indexName: pulumi.decodeInput(map['indexName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
