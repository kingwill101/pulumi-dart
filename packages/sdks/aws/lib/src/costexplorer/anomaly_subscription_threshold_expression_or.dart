// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anomaly_subscription_threshold_expression_or_cost_category.dart';
import 'anomaly_subscription_threshold_expression_or_dimension.dart';
import 'anomaly_subscription_threshold_expression_or_tags.dart';

class const AnomalySubscriptionThresholdExpressionOr({
  /// Configuration block for the filter that's based on  values. See Cost Category below.
  final pulumi.Input<AnomalySubscriptionThresholdExpressionOrCostCategory?>?
  costCategory,

  /// Configuration block for the specific Dimension to use for.
  final pulumi.Input<AnomalySubscriptionThresholdExpressionOrDimension?>?
  dimension,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<AnomalySubscriptionThresholdExpressionOrTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategory':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalySubscriptionThresholdExpressionOrCostCategory,
            Map<String, dynamic>
          >(costCategory, (value) => value.toMap()),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalySubscriptionThresholdExpressionOrDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalySubscriptionThresholdExpressionOrTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategory: pulumi.decodeOptionalObjectInput(
        map['costCategory'],
        AnomalySubscriptionThresholdExpressionOrCostCategory.fromMap,
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        AnomalySubscriptionThresholdExpressionOrDimension.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        AnomalySubscriptionThresholdExpressionOrTags.fromMap,
      ),
    );
  }
}
