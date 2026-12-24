// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analysis_rule_annotator_selector_qa_config_scorecard_list.dart';

class const AnalysisRuleAnnotatorSelectorQaConfig({
  /// Container for a list of scorecards.
  /// Structure is documented below.
  final pulumi.Input<AnalysisRuleAnnotatorSelectorQaConfigScorecardList?>?
  scorecardList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scorecardList':
          ?pulumi.Input.mapOptionalInputValue<
            AnalysisRuleAnnotatorSelectorQaConfigScorecardList,
            Map<String, dynamic>
          >(scorecardList, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scorecardList: pulumi.decodeOptionalObjectInput(
        map['scorecardList'],
        AnalysisRuleAnnotatorSelectorQaConfigScorecardList.fromMap,
      ),
    );
  }
}
