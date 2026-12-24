// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension_action_point.dart';
import 'extension_parameter.dart';

/// Input properties used for looking up and filtering Extension resources.
class const ExtensionState({
  /// Action points defined in the extension. Detailed below.
  final pulumi.Input<List<ExtensionActionPoint>?>? actionPoints,

  /// ARN of the AppConfig Extension.
  final pulumi.Input<String?>? arn,

  /// Information about the extension.
  final pulumi.Input<String?>? description,

  /// Name for the extension. Each extension name in your account must be unique. Extension versions use the same name.
  final pulumi.Input<String?>? name,

  /// Parameters accepted by the extension. You specify parameter values when you associate the extension to an AppConfig resource by using the CreateExtensionAssociation API action. For Lambda extension actions, these parameters are included in the Lambda request object. Detailed below.
  final pulumi.Input<List<ExtensionParameter>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Version number for the extension.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExtensionActionPoint>,
            List<Map<String, dynamic>>
          >(
            actionPoints,
            (value) =>
                pulumi.Input.encodeList<
                  ExtensionActionPoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'arn': ?arn,
      'description': ?description,
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExtensionParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  ExtensionParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionPoints: pulumi.decodeOptionalInput(
        map['actionPoints'],
        (value) => pulumi.decodeObjectList(value, ExtensionActionPoint.fromMap),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(value, ExtensionParameter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
