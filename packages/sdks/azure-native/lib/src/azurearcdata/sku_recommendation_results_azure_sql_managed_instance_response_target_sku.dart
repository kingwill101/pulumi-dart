// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_recommendation_results_azure_sql_managed_instance_response_category.dart';

class const SkuRecommendationResultsAzureSqlManagedInstanceResponseTargetSku({
  final pulumi.Input<
    SkuRecommendationResultsAzureSqlManagedInstanceResponseCategory?
  >?
  category,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category':
          ?pulumi.Input.mapOptionalInputValue<
            SkuRecommendationResultsAzureSqlManagedInstanceResponseCategory,
            Map<String, dynamic>
          >(category, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalObjectInput(
        map['category'],
        SkuRecommendationResultsAzureSqlManagedInstanceResponseCategory.fromMap,
      ),
    );
  }
}
