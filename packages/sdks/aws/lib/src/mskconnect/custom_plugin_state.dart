// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_plugin_location.dart';

/// Input properties used for looking up and filtering CustomPlugin resources.
class const CustomPluginState({
  /// the ARN of the custom plugin.
  final pulumi.Input<String?>? arn,

  /// Type of the plugin file. Allowed values are `ZIP` and `JAR`.
  final pulumi.Input<String?>? contentType,

  /// Summary description of the custom plugin.
  final pulumi.Input<String?>? description,

  /// an ID of the latest successfully created revision of the custom plugin.
  final pulumi.Input<int?>? latestRevision,

  /// Information about the location of a custom plugin. See `location` Block for details.
  final pulumi.Input<CustomPluginLocation?>? location,

  /// Name of the custom plugin.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// the state of the custom plugin.
  final pulumi.Input<String?>? state,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'contentType': ?contentType,
      'description': ?description,
      'latestRevision': ?latestRevision,
      'location':
          ?pulumi.Input.mapOptionalInputValue<
            CustomPluginLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      latestRevision: pulumi.decodeOptionalInput(
        map['latestRevision'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptionalObjectInput(
        map['location'],
        CustomPluginLocation.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
