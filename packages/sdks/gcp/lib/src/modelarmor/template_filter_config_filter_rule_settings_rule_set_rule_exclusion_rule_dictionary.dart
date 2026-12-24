// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'template_filter_config_filter_rule_settings_rule_set_rule_exclusion_rule_dictionary_word_list.dart';

class const TemplateFilterConfigFilterRuleSettingsRuleSetRuleExclusionRuleDictionary({
  /// Message defining a list of words or phrases.
  /// Structure is documented below.
  final pulumi.Input<
    TemplateFilterConfigFilterRuleSettingsRuleSetRuleExclusionRuleDictionaryWordList?
  >?
  wordList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'wordList':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateFilterConfigFilterRuleSettingsRuleSetRuleExclusionRuleDictionaryWordList,
            Map<String, dynamic>
          >(wordList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      wordList: pulumi.decodeOptionalObjectInput(
        map['wordList'],
        TemplateFilterConfigFilterRuleSettingsRuleSetRuleExclusionRuleDictionaryWordList
            .fromMap,
      ),
    );
  }
}
