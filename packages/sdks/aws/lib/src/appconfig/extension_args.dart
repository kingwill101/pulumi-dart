// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension_action_point.dart';
import 'extension_parameter.dart';

/// {@template pulumi_appconfig_extension_extension_args_doc}
/// The set of arguments for Extension.
/// {@endtemplate}
/// {@macro pulumi_appconfig_extension_extension_args_doc}
class const ExtensionArgs({
  /// Action points defined in the extension. Detailed below.
  required final pulumi.Input<List<ExtensionActionPoint>> actionPoints,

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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionPoints':
          pulumi.Input.mapInputValue<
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionPoints: pulumi.decodeInput(
        map['actionPoints'],
        (value) => pulumi.decodeObjectList(value, ExtensionActionPoint.fromMap),
      ),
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
    );
  }
}
