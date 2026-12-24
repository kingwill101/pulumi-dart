// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_recommendation_results_azure_sql_database_response_category.dart';

class const SkuRecommendationResultsAzureSqlDatabaseResponseTargetSku({
  final pulumi.Input<SkuRecommendationResultsAzureSqlDatabaseResponseCategory?>?
  category,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category':
          ?pulumi.Input.mapOptionalInputValue<
            SkuRecommendationResultsAzureSqlDatabaseResponseCategory,
            Map<String, dynamic>
          >(category, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalObjectInput(
        map['category'],
        SkuRecommendationResultsAzureSqlDatabaseResponseCategory.fromMap,
      ),
    );
  }
}
