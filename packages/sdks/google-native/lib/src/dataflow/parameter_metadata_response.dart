// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parameter_metadata_enum_option_response.dart';

/// Metadata for a specific parameter.
class const ParameterMetadataResponse({
  /// Optional. Additional metadata for describing this parameter.
  required final pulumi.Input<Map<String, String>> customMetadata,

  /// Optional. The default values will pre-populate the parameter with the given value from the proto. If default_value is left empty, the parameter will be populated with a default of the relevant type, e.g. false for a boolean.
  required final pulumi.Input<String> defaultValue,

  /// Optional. The options shown when ENUM ParameterType is specified.
  required final pulumi.Input<List<ParameterMetadataEnumOptionResponse>>
  enumOptions,

  /// Optional. Specifies a group name for this parameter to be rendered under. Group header text will be rendered exactly as specified in this field. Only considered when parent_name is NOT provided.
  required final pulumi.Input<String> groupName,

  /// The help text to display for the parameter.
  required final pulumi.Input<String> helpText,

  /// Optional. Whether the parameter is optional. Defaults to false.
  required final pulumi.Input<bool> isOptional,

  /// The label to display for the parameter.
  required final pulumi.Input<String> label,

  /// The name of the parameter.
  required final pulumi.Input<String> name,

  /// Optional. The type of the parameter. Used for selecting input picker.
  required final pulumi.Input<String> paramType,

  /// Optional. Specifies the name of the parent parameter. Used in conjunction with 'parent_trigger_values' to make this parameter conditional (will only be rendered conditionally). Should be mappable to a ParameterMetadata.name field.
  required final pulumi.Input<String> parentName,

  /// Optional. The value(s) of the 'parent_name' parameter which will trigger this parameter to be shown. If left empty, ANY non-empty value in parent_name will trigger this parameter to be shown. Only considered when this parameter is conditional (when 'parent_name' has been provided).
  required final pulumi.Input<List<String>> parentTriggerValues,

  /// Optional. Regexes that the parameter must match.
  required final pulumi.Input<List<String>> regexes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customMetadata': customMetadata,
      'defaultValue': defaultValue,
      'enumOptions':
          pulumi.Input.mapInputValue<
            List<ParameterMetadataEnumOptionResponse>,
            List<Map<String, dynamic>>
          >(
            enumOptions,
            (value) =>
                pulumi.Input.encodeList<
                  ParameterMetadataEnumOptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groupName': groupName,
      'helpText': helpText,
      'isOptional': isOptional,
      'label': label,
      'name': name,
      'paramType': paramType,
      'parentName': parentName,
      'parentTriggerValues': parentTriggerValues,
      'regexes': regexes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customMetadata: pulumi.decodeInput(
        map['customMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      defaultValue: pulumi.decodeInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      enumOptions: pulumi.decodeInput(
        map['enumOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          ParameterMetadataEnumOptionResponse.fromMap,
        ),
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      helpText: pulumi.decodeInput(map['helpText'], pulumi.decodeString),
      isOptional: pulumi.decodeInput(map['isOptional'], pulumi.decodeBool),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      paramType: pulumi.decodeInput(map['paramType'], pulumi.decodeString),
      parentName: pulumi.decodeInput(map['parentName'], pulumi.decodeString),
      parentTriggerValues: pulumi.decodeInput(
        map['parentTriggerValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regexes: pulumi.decodeInput(
        map['regexes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
