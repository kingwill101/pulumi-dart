// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_param_spec_entry_config_input_display_option.dart';
import 'enterprise_crm_eventbus_proto_param_spec_entry_config_parameter_name_option.dart';

class const EnterpriseCrmEventbusProtoParamSpecEntryConfig({
  /// A short phrase to describe what this parameter contains.
  final pulumi.Input<String?>? descriptivePhrase,

  /// Detailed help text for this parameter containing information not provided elsewhere. For example, instructions on how to migrate from a deprecated parameter.
  final pulumi.Input<String?>? helpText,

  /// Whether the default value is hidden in the UI.
  final pulumi.Input<bool?>? hideDefaultValue,
  final pulumi.Input<
    EnterpriseCrmEventbusProtoParamSpecEntryConfigInputDisplayOption?
  >?
  inputDisplayOption,

  /// Whether this field is hidden in the UI.
  final pulumi.Input<bool?>? isHidden,

  /// A user-friendly label for the parameter.
  final pulumi.Input<String?>? label,
  final pulumi.Input<
    EnterpriseCrmEventbusProtoParamSpecEntryConfigParameterNameOption?
  >?
  parameterNameOption,

  /// A user-friendly label for subSection under which the parameter will be displayed.
  final pulumi.Input<String?>? subSectionLabel,

  /// Placeholder text which will appear in the UI input form for this parameter.
  final pulumi.Input<String?>? uiPlaceholderText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'descriptivePhrase': ?descriptivePhrase,
      'helpText': ?helpText,
      'hideDefaultValue': ?hideDefaultValue,
      'inputDisplayOption':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoParamSpecEntryConfigInputDisplayOption,
            String
          >(inputDisplayOption, (value) => value.wireValue),
      'isHidden': ?isHidden,
      'label': ?label,
      'parameterNameOption':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoParamSpecEntryConfigParameterNameOption,
            String
          >(parameterNameOption, (value) => value.wireValue),
      'subSectionLabel': ?subSectionLabel,
      'uiPlaceholderText': ?uiPlaceholderText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      descriptivePhrase: pulumi.decodeOptionalInput(
        map['descriptivePhrase'],
        pulumi.decodeString,
      ),
      helpText: pulumi.decodeOptionalInput(
        map['helpText'],
        pulumi.decodeString,
      ),
      hideDefaultValue: pulumi.decodeOptionalInput(
        map['hideDefaultValue'],
        pulumi.decodeBool,
      ),
      inputDisplayOption: pulumi.decodeEnumOptionalInput(
        map['inputDisplayOption'],
        EnterpriseCrmEventbusProtoParamSpecEntryConfigInputDisplayOption
            .fromValue,
      ),
      isHidden: pulumi.decodeOptionalInput(map['isHidden'], pulumi.decodeBool),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      parameterNameOption: pulumi.decodeEnumOptionalInput(
        map['parameterNameOption'],
        EnterpriseCrmEventbusProtoParamSpecEntryConfigParameterNameOption
            .fromValue,
      ),
      subSectionLabel: pulumi.decodeOptionalInput(
        map['subSectionLabel'],
        pulumi.decodeString,
      ),
      uiPlaceholderText: pulumi.decodeOptionalInput(
        map['uiPlaceholderText'],
        pulumi.decodeString,
      ),
    );
  }
}
