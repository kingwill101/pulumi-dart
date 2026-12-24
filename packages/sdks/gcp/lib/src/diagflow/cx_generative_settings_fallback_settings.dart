// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_generative_settings_fallback_settings_prompt_template.dart';

class const CxGenerativeSettingsFallbackSettings({
  /// Stored prompts that can be selected, for example default templates like "conservative" or "chatty", or user defined ones.
  /// Structure is documented below.
  final pulumi.Input<List<CxGenerativeSettingsFallbackSettingsPromptTemplate>?>?
  promptTemplates,

  /// Display name of the selected prompt.
  final pulumi.Input<String?>? selectedPrompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'promptTemplates':
          ?pulumi.Input.mapOptionalInputValue<
            List<CxGenerativeSettingsFallbackSettingsPromptTemplate>,
            List<Map<String, dynamic>>
          >(
            promptTemplates,
            (value) =>
                pulumi.Input.encodeList<
                  CxGenerativeSettingsFallbackSettingsPromptTemplate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selectedPrompt': ?selectedPrompt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      promptTemplates: pulumi.decodeOptionalInput(
        map['promptTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          CxGenerativeSettingsFallbackSettingsPromptTemplate.fromMap,
        ),
      ),
      selectedPrompt: pulumi.decodeOptionalInput(
        map['selectedPrompt'],
        pulumi.decodeString,
      ),
    );
  }
}
