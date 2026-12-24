// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_type_external_source_setting_grammar_slot_type_setting.dart';

class const V2modelsSlotTypeExternalSourceSetting({
  /// Settings required for a slot type based on a grammar that you provide.
  /// See `grammarSlotTypeSetting` argument reference below.
  final pulumi.Input<
    List<V2modelsSlotTypeExternalSourceSettingGrammarSlotTypeSetting>?
  >?
  grammarSlotTypeSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grammarSlotTypeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotTypeExternalSourceSettingGrammarSlotTypeSetting>,
            List<Map<String, dynamic>>
          >(
            grammarSlotTypeSettings,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotTypeExternalSourceSettingGrammarSlotTypeSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grammarSlotTypeSettings: pulumi.decodeOptionalInput(
        map['grammarSlotTypeSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotTypeExternalSourceSettingGrammarSlotTypeSetting.fromMap,
        ),
      ),
    );
  }
}
