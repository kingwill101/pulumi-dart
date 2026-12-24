// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_phrase_match_rule_response.dart';

/// A message representing a rule in the phrase matcher.
class const GoogleCloudContactcenterinsightsV1PhraseMatchRuleGroupResponse({
  /// A list of phrase match rules that are included in this group.
  required final pulumi.Input<
    List<GoogleCloudContactcenterinsightsV1PhraseMatchRuleResponse>
  >
  phraseMatchRules,

  /// The type of this phrase match rule group.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'phraseMatchRules':
          pulumi.Input.mapInputValue<
            List<GoogleCloudContactcenterinsightsV1PhraseMatchRuleResponse>,
            List<Map<String, dynamic>>
          >(
            phraseMatchRules,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudContactcenterinsightsV1PhraseMatchRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      phraseMatchRules: pulumi.decodeInput(
        map['phraseMatchRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudContactcenterinsightsV1PhraseMatchRuleResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
