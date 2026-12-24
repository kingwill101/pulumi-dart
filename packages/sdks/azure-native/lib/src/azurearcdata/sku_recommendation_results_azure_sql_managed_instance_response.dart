// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_recommendation_results_azure_sql_managed_instance_response_target_sku.dart';
import 'sku_recommendation_results_monthly_cost_response.dart';

/// SKU Recommendation results for Azure SQL Managed Instance.
class const SkuRecommendationResultsAzureSqlManagedInstanceResponse({
  /// The Monthly cost of the particular SKU.
  final pulumi.Input<SkuRecommendationResultsMonthlyCostResponse?>? monthlyCost,

  /// Number of blocker issues to fix before migrating to the target platform.
  final pulumi.Input<int?>? numberOfServerBlockerIssues,

  /// The target recommendation Status for this database.
  final pulumi.Input<String?>? recommendationStatus,
  final pulumi.Input<
    SkuRecommendationResultsAzureSqlManagedInstanceResponseTargetSku?
  >?
  targetSku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monthlyCost':
          ?pulumi.Input.mapOptionalInputValue<
            SkuRecommendationResultsMonthlyCostResponse,
            Map<String, dynamic>
          >(monthlyCost, (value) => value.toMap()),
      'numberOfServerBlockerIssues': ?numberOfServerBlockerIssues,
      'recommendationStatus': ?recommendationStatus,
      'targetSku':
          ?pulumi.Input.mapOptionalInputValue<
            SkuRecommendationResultsAzureSqlManagedInstanceResponseTargetSku,
            Map<String, dynamic>
          >(targetSku, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monthlyCost: pulumi.decodeOptionalObjectInput(
        map['monthlyCost'],
        SkuRecommendationResultsMonthlyCostResponse.fromMap,
      ),
      numberOfServerBlockerIssues: pulumi.decodeOptionalInput(
        map['numberOfServerBlockerIssues'],
        pulumi.decodeInt,
      ),
      recommendationStatus: pulumi.decodeOptionalInput(
        map['recommendationStatus'],
        pulumi.decodeString,
      ),
      targetSku: pulumi.decodeOptionalObjectInput(
        map['targetSku'],
        SkuRecommendationResultsAzureSqlManagedInstanceResponseTargetSku
            .fromMap,
      ),
    );
  }
}
