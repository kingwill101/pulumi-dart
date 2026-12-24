// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anomaly_subscription_threshold_expression_and.dart';
import 'anomaly_subscription_threshold_expression_cost_category.dart';
import 'anomaly_subscription_threshold_expression_dimension.dart';
import 'anomaly_subscription_threshold_expression_not.dart';
import 'anomaly_subscription_threshold_expression_or.dart';
import 'anomaly_subscription_threshold_expression_tags.dart';

class const AnomalySubscriptionThresholdExpression({
  /// Return results that match both Dimension objects.
  final pulumi.Input<List<AnomalySubscriptionThresholdExpressionAnd>?>? ands,

  /// Configuration block for the filter that's based on  values. See Cost Category below.
  final pulumi.Input<AnomalySubscriptionThresholdExpressionCostCategory?>?
  costCategory,

  /// Configuration block for the specific Dimension to use for.
  final pulumi.Input<AnomalySubscriptionThresholdExpressionDimension?>?
  dimension,

  /// Return results that do not match the Dimension object.
  final pulumi.Input<AnomalySubscriptionThresholdExpressionNot?>? not,

  /// Return results that match either Dimension object.
  final pulumi.Input<List<AnomalySubscriptionThresholdExpressionOr>?>? ors,

  /// Configuration block for the specific Tag to use for. See Tags below.
  final pulumi.Input<AnomalySubscriptionThresholdExpressionTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnomalySubscriptionThresholdExpressionAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  AnomalySubscriptionThresholdExpressionAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategory':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalySubscriptionThresholdExpressionCostCategory,
            Map<String, dynamic>
          >(costCategory, (value) => value.toMap()),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalySubscriptionThresholdExpressionDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'not':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalySubscriptionThresholdExpressionNot,
            Map<String, dynamic>
          >(not, (value) => value.toMap()),
      'ors':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnomalySubscriptionThresholdExpressionOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  AnomalySubscriptionThresholdExpressionOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalySubscriptionThresholdExpressionTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeOptionalInput(
        map['ands'],
        (value) => pulumi.decodeObjectList(
          value,
          AnomalySubscriptionThresholdExpressionAnd.fromMap,
        ),
      ),
      costCategory: pulumi.decodeOptionalObjectInput(
        map['costCategory'],
        AnomalySubscriptionThresholdExpressionCostCategory.fromMap,
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        AnomalySubscriptionThresholdExpressionDimension.fromMap,
      ),
      not: pulumi.decodeOptionalObjectInput(
        map['not'],
        AnomalySubscriptionThresholdExpressionNot.fromMap,
      ),
      ors: pulumi.decodeOptionalInput(
        map['ors'],
        (value) => pulumi.decodeObjectList(
          value,
          AnomalySubscriptionThresholdExpressionOr.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        AnomalySubscriptionThresholdExpressionTags.fromMap,
      ),
    );
  }
}
