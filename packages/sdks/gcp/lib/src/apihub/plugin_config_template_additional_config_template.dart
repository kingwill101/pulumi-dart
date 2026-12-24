// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plugin_config_template_additional_config_template_enum_option.dart';
import 'plugin_config_template_additional_config_template_multi_select_option.dart';

class const PluginConfigTemplateAdditionalConfigTemplate({
  /// Description.
  final pulumi.Input<String?>? description,

  /// Enum options. To be populated if `ValueType` is `ENUM`.
  /// Structure is documented below.
  final pulumi.Input<
    List<PluginConfigTemplateAdditionalConfigTemplateEnumOption>?
  >?
  enumOptions,

  /// ID of the config variable. Must be unique within the configuration.
  required final pulumi.Input<String> id,

  /// Multi select options. To be populated if `ValueType` is `MULTI_SELECT`.
  /// Structure is documented below.
  final pulumi.Input<
    List<PluginConfigTemplateAdditionalConfigTemplateMultiSelectOption>?
  >?
  multiSelectOptions,

  /// Flag represents that this `ConfigVariable` must be provided for a
  /// PluginInstance.
  final pulumi.Input<bool?>? required,

  /// Regular expression in RE2 syntax used for validating the `value` of a
  /// `ConfigVariable`.
  final pulumi.Input<String?>? validationRegex,

  /// Type of the parameter: string, int, bool etc.
  /// Possible values:
  /// VALUE_TYPE_UNSPECIFIED
  /// STRING
  /// INT
  /// BOOL
  /// SECRET
  /// ENUM
  /// MULTI_SELECT
  /// MULTI_STRING
  /// MULTI_INT
  required final pulumi.Input<String> valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'enumOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PluginConfigTemplateAdditionalConfigTemplateEnumOption>,
            List<Map<String, dynamic>>
          >(
            enumOptions,
            (value) =>
                pulumi.Input.encodeList<
                  PluginConfigTemplateAdditionalConfigTemplateEnumOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'multiSelectOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PluginConfigTemplateAdditionalConfigTemplateMultiSelectOption>,
            List<Map<String, dynamic>>
          >(
            multiSelectOptions,
            (value) =>
                pulumi.Input.encodeList<
                  PluginConfigTemplateAdditionalConfigTemplateMultiSelectOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'required': ?required,
      'validationRegex': ?validationRegex,
      'valueType': valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enumOptions: pulumi.decodeOptionalInput(
        map['enumOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          PluginConfigTemplateAdditionalConfigTemplateEnumOption.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      multiSelectOptions: pulumi.decodeOptionalInput(
        map['multiSelectOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          PluginConfigTemplateAdditionalConfigTemplateMultiSelectOption.fromMap,
        ),
      ),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      validationRegex: pulumi.decodeOptionalInput(
        map['validationRegex'],
        pulumi.decodeString,
      ),
      valueType: pulumi.decodeInput(map['valueType'], pulumi.decodeString),
    );
  }
}
