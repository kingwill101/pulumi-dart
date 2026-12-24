// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'indexing_rule_rule_probabilistic.dart';

class const IndexingRuleRule({
  /// Indexing rule configuration used to probabilistically sample traceIds. See `probabilistic` Block below.
  final pulumi.Input<IndexingRuleRuleProbabilistic?>? probabilistic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'probabilistic':
          ?pulumi.Input.mapOptionalInputValue<
            IndexingRuleRuleProbabilistic,
            Map<String, dynamic>
          >(probabilistic, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      probabilistic: pulumi.decodeOptionalObjectInput(
        map['probabilistic'],
        IndexingRuleRuleProbabilistic.fromMap,
      ),
    );
  }
}
