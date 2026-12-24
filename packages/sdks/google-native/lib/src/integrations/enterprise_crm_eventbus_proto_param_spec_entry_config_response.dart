// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseCrmEventbusProtoParamSpecEntryConfigResponse({
  /// A short phrase to describe what this parameter contains.
  required final pulumi.Input<String> descriptivePhrase,

  /// Detailed help text for this parameter containing information not provided elsewhere. For example, instructions on how to migrate from a deprecated parameter.
  required final pulumi.Input<String> helpText,

  /// Whether the default value is hidden in the UI.
  required final pulumi.Input<bool> hideDefaultValue,
  required final pulumi.Input<String> inputDisplayOption,

  /// Whether this field is hidden in the UI.
  required final pulumi.Input<bool> isHidden,

  /// A user-friendly label for the parameter.
  required final pulumi.Input<String> label,
  required final pulumi.Input<String> parameterNameOption,

  /// A user-friendly label for subSection under which the parameter will be displayed.
  required final pulumi.Input<String> subSectionLabel,

  /// Placeholder text which will appear in the UI input form for this parameter.
  required final pulumi.Input<String> uiPlaceholderText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'descriptivePhrase': descriptivePhrase,
      'helpText': helpText,
      'hideDefaultValue': hideDefaultValue,
      'inputDisplayOption': inputDisplayOption,
      'isHidden': isHidden,
      'label': label,
      'parameterNameOption': parameterNameOption,
      'subSectionLabel': subSectionLabel,
      'uiPlaceholderText': uiPlaceholderText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      descriptivePhrase: pulumi.decodeInput(
        map['descriptivePhrase'],
        pulumi.decodeString,
      ),
      helpText: pulumi.decodeInput(map['helpText'], pulumi.decodeString),
      hideDefaultValue: pulumi.decodeInput(
        map['hideDefaultValue'],
        pulumi.decodeBool,
      ),
      inputDisplayOption: pulumi.decodeInput(
        map['inputDisplayOption'],
        pulumi.decodeString,
      ),
      isHidden: pulumi.decodeInput(map['isHidden'], pulumi.decodeBool),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      parameterNameOption: pulumi.decodeInput(
        map['parameterNameOption'],
        pulumi.decodeString,
      ),
      subSectionLabel: pulumi.decodeInput(
        map['subSectionLabel'],
        pulumi.decodeString,
      ),
      uiPlaceholderText: pulumi.decodeInput(
        map['uiPlaceholderText'],
        pulumi.decodeString,
      ),
    );
  }
}
