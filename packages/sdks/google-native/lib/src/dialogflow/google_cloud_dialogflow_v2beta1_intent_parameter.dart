// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents intent parameters.
class const GoogleCloudDialogflowV2beta1IntentParameter({
  /// Optional. The default value to use when the `value` yields an empty result. Default values can be extracted from contexts by using the following syntax: `#context_name.parameter_name`.
  final pulumi.Input<String?>? defaultValue,

  /// The name of the parameter.
  required final pulumi.Input<String> displayName,

  /// Optional. The name of the entity type, prefixed with `@`, that describes values of the parameter. If the parameter is required, this must be provided.
  final pulumi.Input<String?>? entityTypeDisplayName,

  /// Optional. Indicates whether the parameter represents a list of values.
  final pulumi.Input<bool?>? isList,

  /// Optional. Indicates whether the parameter is required. That is, whether the intent cannot be completed without collecting the parameter value.
  final pulumi.Input<bool?>? mandatory,

  /// The unique identifier of this parameter.
  final pulumi.Input<String?>? name,

  /// Optional. The collection of prompts that the agent can present to the user in order to collect a value for the parameter.
  final pulumi.Input<List<String>?>? prompts,

  /// Optional. The definition of the parameter value. It can be: - a constant string, - a parameter value defined as `$parameter_name`, - an original parameter value defined as `$parameter_name.original`, - a parameter value from some context defined as `#context_name.parameter_name`.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': ?defaultValue,
      'displayName': displayName,
      'entityTypeDisplayName': ?entityTypeDisplayName,
      'isList': ?isList,
      'mandatory': ?mandatory,
      'name': ?name,
      'prompts': ?prompts,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      entityTypeDisplayName: pulumi.decodeOptionalInput(
        map['entityTypeDisplayName'],
        pulumi.decodeString,
      ),
      isList: pulumi.decodeOptionalInput(map['isList'], pulumi.decodeBool),
      mandatory: pulumi.decodeOptionalInput(
        map['mandatory'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prompts: pulumi.decodeOptionalInput(
        map['prompts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
