// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_type_value_selection_setting_advanced_recognition_setting.dart';
import 'v2models_slot_type_value_selection_setting_regex_filter.dart';

class const V2modelsSlotTypeValueSelectionSetting({
  /// Provides settings that enable advanced recognition settings for slot values.
  /// You can use this to enable using slot values as a custom vocabulary for recognizing user utterances.
  /// See `advancedRecognitionSetting` argument reference below.
  final pulumi.Input<
    List<V2modelsSlotTypeValueSelectionSettingAdvancedRecognitionSetting>?
  >?
  advancedRecognitionSettings,

  /// Used to validate the value of the slot.
  /// See `regexFilter` argument reference below.
  final pulumi.Input<List<V2modelsSlotTypeValueSelectionSettingRegexFilter>?>?
  regexFilters,

  /// Determines the slot resolution strategy that Amazon Lex uses to return slot type values.
  /// Valid values are `OriginalValue`, `TopResolution`, and `Concatenation`.
  required final pulumi.Input<String> resolutionStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedRecognitionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsSlotTypeValueSelectionSettingAdvancedRecognitionSetting
            >,
            List<Map<String, dynamic>>
          >(
            advancedRecognitionSettings,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotTypeValueSelectionSettingAdvancedRecognitionSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regexFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotTypeValueSelectionSettingRegexFilter>,
            List<Map<String, dynamic>>
          >(
            regexFilters,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotTypeValueSelectionSettingRegexFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resolutionStrategy': resolutionStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedRecognitionSettings: pulumi.decodeOptionalInput(
        map['advancedRecognitionSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotTypeValueSelectionSettingAdvancedRecognitionSetting
              .fromMap,
        ),
      ),
      regexFilters: pulumi.decodeOptionalInput(
        map['regexFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotTypeValueSelectionSettingRegexFilter.fromMap,
        ),
      ),
      resolutionStrategy: pulumi.decodeInput(
        map['resolutionStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
