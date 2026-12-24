// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_recommendation_summary_response.dart';

/// The target readiness for migration for this database.
class const TargetReadinessResponse({
  /// The SKU recommendation summary.
  final pulumi.Input<SkuRecommendationSummaryResponse?>? azureSqlDatabase,

  /// The SKU recommendation summary.
  final pulumi.Input<SkuRecommendationSummaryResponse?>?
  azureSqlManagedInstance,

  /// The SKU recommendation summary.
  final pulumi.Input<SkuRecommendationSummaryResponse?>? azureSqlVirtualMachine,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureSqlDatabase':
          ?pulumi.Input.mapOptionalInputValue<
            SkuRecommendationSummaryResponse,
            Map<String, dynamic>
          >(azureSqlDatabase, (value) => value.toMap()),
      'azureSqlManagedInstance':
          ?pulumi.Input.mapOptionalInputValue<
            SkuRecommendationSummaryResponse,
            Map<String, dynamic>
          >(azureSqlManagedInstance, (value) => value.toMap()),
      'azureSqlVirtualMachine':
          ?pulumi.Input.mapOptionalInputValue<
            SkuRecommendationSummaryResponse,
            Map<String, dynamic>
          >(azureSqlVirtualMachine, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureSqlDatabase: pulumi.decodeOptionalObjectInput(
        map['azureSqlDatabase'],
        SkuRecommendationSummaryResponse.fromMap,
      ),
      azureSqlManagedInstance: pulumi.decodeOptionalObjectInput(
        map['azureSqlManagedInstance'],
        SkuRecommendationSummaryResponse.fromMap,
      ),
      azureSqlVirtualMachine: pulumi.decodeOptionalObjectInput(
        map['azureSqlVirtualMachine'],
        SkuRecommendationSummaryResponse.fromMap,
      ),
    );
  }
}
