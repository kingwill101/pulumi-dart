// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_thing_thing_args_doc}
/// The set of arguments for Thing.
/// {@endtemplate}
/// {@macro pulumi_iot_thing_thing_args_doc}
class const ThingArgs({
  /// Map of attributes of the thing.
  final pulumi.Input<Map<String, String>?>? attributes,

  /// The name of the thing.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The thing type name.
  final pulumi.Input<String?>? thingTypeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'name': ?name,
      'region': ?region,
      'thingTypeName': ?thingTypeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      thingTypeName: pulumi.decodeOptionalInput(
        map['thingTypeName'],
        pulumi.decodeString,
      ),
    );
  }
}
