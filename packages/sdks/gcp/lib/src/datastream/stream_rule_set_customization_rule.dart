// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_rule_set_customization_rule_bigquery_clustering.dart';
import 'stream_rule_set_customization_rule_bigquery_partitioning.dart';

class const StreamRuleSetCustomizationRule({
  /// BigQuery clustering rule.
  /// Structure is documented below.
  final pulumi.Input<StreamRuleSetCustomizationRuleBigqueryClustering?>?
  bigqueryClustering,

  /// BigQuery partitioning rule.
  /// Structure is documented below.
  final pulumi.Input<StreamRuleSetCustomizationRuleBigqueryPartitioning?>?
  bigqueryPartitioning,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryClustering':
          ?pulumi.Input.mapOptionalInputValue<
            StreamRuleSetCustomizationRuleBigqueryClustering,
            Map<String, dynamic>
          >(bigqueryClustering, (value) => value.toMap()),
      'bigqueryPartitioning':
          ?pulumi.Input.mapOptionalInputValue<
            StreamRuleSetCustomizationRuleBigqueryPartitioning,
            Map<String, dynamic>
          >(bigqueryPartitioning, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryClustering: pulumi.decodeOptionalObjectInput(
        map['bigqueryClustering'],
        StreamRuleSetCustomizationRuleBigqueryClustering.fromMap,
      ),
      bigqueryPartitioning: pulumi.decodeOptionalObjectInput(
        map['bigqueryPartitioning'],
        StreamRuleSetCustomizationRuleBigqueryPartitioning.fromMap,
      ),
    );
  }
}
