// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'map_configuration.dart';

/// {@template pulumi_location_map_map_args_doc}
/// The set of arguments for Map.
/// {@endtemplate}
/// {@macro pulumi_location_map_map_args_doc}
class const MapArgs({
  /// Configuration block with the map style selected from an available data provider. Detailed below.
  required final pulumi.Input<MapConfiguration> configuration,

  /// An optional description for the map resource.
  final pulumi.Input<String?>? description,

  /// The name for the map resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> mapName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value tags for the map. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<MapConfiguration, Map<String, dynamic>>(
            configuration,
            (value) => value.toMap(),
          ),
      'description': ?description,
      'mapName': mapName,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        MapConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      mapName: pulumi.decodeInput(map['mapName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
