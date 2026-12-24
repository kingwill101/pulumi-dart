// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_type_external_source_setting_grammar_slot_type_setting_source.dart';

class const V2modelsSlotTypeExternalSourceSettingGrammarSlotTypeSetting({
  /// Source of the grammar used to create the slot type.
  /// See `source` argument reference below.
  final pulumi.Input<
    List<V2modelsSlotTypeExternalSourceSettingGrammarSlotTypeSettingSource>?
  >?
  sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsSlotTypeExternalSourceSettingGrammarSlotTypeSettingSource
            >,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotTypeExternalSourceSettingGrammarSlotTypeSettingSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotTypeExternalSourceSettingGrammarSlotTypeSettingSource
              .fromMap,
        ),
      ),
    );
  }
}
