// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Thing resources.
class const ThingState({
  /// The ARN of the thing.
  final pulumi.Input<String?>? arn,

  /// Map of attributes of the thing.
  final pulumi.Input<Map<String, String>?>? attributes,

  /// The default client ID.
  final pulumi.Input<String?>? defaultClientId,

  /// The name of the thing.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The thing type name.
  final pulumi.Input<String?>? thingTypeName,

  /// The current version of the thing record in the registry.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attributes': ?attributes,
      'defaultClientId': ?defaultClientId,
      'name': ?name,
      'region': ?region,
      'thingTypeName': ?thingTypeName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultClientId: pulumi.decodeOptionalInput(
        map['defaultClientId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      thingTypeName: pulumi.decodeOptionalInput(
        map['thingTypeName'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
