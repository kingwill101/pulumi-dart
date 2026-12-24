// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_plugin_location.dart';

/// {@template pulumi_mskconnect_custom_plugin_custom_plugin_args_doc}
/// The set of arguments for CustomPlugin.
/// {@endtemplate}
/// {@macro pulumi_mskconnect_custom_plugin_custom_plugin_args_doc}
class const CustomPluginArgs({
  /// Type of the plugin file. Allowed values are `ZIP` and `JAR`.
  required final pulumi.Input<String> contentType,

  /// Summary description of the custom plugin.
  final pulumi.Input<String?>? description,

  /// Information about the location of a custom plugin. See `location` Block for details.
  required final pulumi.Input<CustomPluginLocation> location,

  /// Name of the custom plugin.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': contentType,
      'description': ?description,
      'location':
          pulumi.Input.mapInputValue<
            CustomPluginLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeObjectInput(
        map['location'],
        CustomPluginLocation.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
