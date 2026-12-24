// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'thing_group_properties.dart';

/// {@template pulumi_iot_thing_group_thing_group_args_doc}
/// The set of arguments for ThingGroup.
/// {@endtemplate}
/// {@macro pulumi_iot_thing_group_thing_group_args_doc}
class const ThingGroupArgs({
  /// The name of the Thing Group.
  final pulumi.Input<String?>? name,

  /// The name of the parent Thing Group.
  final pulumi.Input<String?>? parentGroupName,

  /// The Thing Group properties. Defined below.
  final pulumi.Input<ThingGroupProperties?>? properties,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'parentGroupName': ?parentGroupName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ThingGroupProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentGroupName: pulumi.decodeOptionalInput(
        map['parentGroupName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ThingGroupProperties.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
