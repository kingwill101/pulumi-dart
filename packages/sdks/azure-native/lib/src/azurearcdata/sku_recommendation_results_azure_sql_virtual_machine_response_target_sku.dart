// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_recommendation_results_azure_sql_virtual_machine_response_category.dart';

class const SkuRecommendationResultsAzureSqlVirtualMachineResponseTargetSku({
  final pulumi.Input<
    SkuRecommendationResultsAzureSqlVirtualMachineResponseCategory?
  >?
  category,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category':
          ?pulumi.Input.mapOptionalInputValue<
            SkuRecommendationResultsAzureSqlVirtualMachineResponseCategory,
            Map<String, dynamic>
          >(category, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalObjectInput(
        map['category'],
        SkuRecommendationResultsAzureSqlVirtualMachineResponseCategory.fromMap,
      ),
    );
  }
}
