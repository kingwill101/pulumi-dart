// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'thing_type_properties.dart';

/// {@template pulumi_iot_thing_type_thing_type_args_doc}
/// The set of arguments for ThingType.
/// {@endtemplate}
/// {@macro pulumi_iot_thing_type_thing_type_args_doc}
class const ThingTypeArgs({
  /// Whether the thing type is deprecated. If true, no new things could be associated with this type.
  final pulumi.Input<bool?>? deprecated,

  /// The name of the thing type.
  final pulumi.Input<String?>? name,

  /// , Configuration block that can contain the following properties of the thing type:
  final pulumi.Input<ThingTypeProperties?>? properties,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deprecated': ?deprecated,
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ThingTypeProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deprecated: pulumi.decodeOptionalInput(
        map['deprecated'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ThingTypeProperties.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
