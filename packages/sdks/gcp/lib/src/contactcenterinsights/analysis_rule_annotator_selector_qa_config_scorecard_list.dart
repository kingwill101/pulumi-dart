// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalysisRuleAnnotatorSelectorQaConfigScorecardList({
  /// List of QaScorecardRevisions.
  final pulumi.Input<List<String>?>? qaScorecardRevisions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'qaScorecardRevisions': ?qaScorecardRevisions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      qaScorecardRevisions: pulumi.decodeOptionalInput(
        map['qaScorecardRevisions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
