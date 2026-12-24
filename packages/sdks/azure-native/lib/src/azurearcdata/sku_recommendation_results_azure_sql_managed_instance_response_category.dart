// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SkuRecommendationResultsAzureSqlManagedInstanceResponseCategory({
  /// The compute tier of the target SKU.
  final pulumi.Input<String?>? computeTier,

  /// The hardware type of the target SKU.
  final pulumi.Input<String?>? hardwareType,

  /// The SQL purchasing model of the target SKU.
  final pulumi.Input<String?>? sqlPurchasingModel,

  /// The SQL service tier of the target SKU.
  final pulumi.Input<String?>? sqlServiceTier,

  /// Indicates if zone redundancy is available for the target SKU.
  final pulumi.Input<bool?>? zoneRedundancyAvailable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeTier': ?computeTier,
      'hardwareType': ?hardwareType,
      'sqlPurchasingModel': ?sqlPurchasingModel,
      'sqlServiceTier': ?sqlServiceTier,
      'zoneRedundancyAvailable': ?zoneRedundancyAvailable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeTier: pulumi.decodeOptionalInput(
        map['computeTier'],
        pulumi.decodeString,
      ),
      hardwareType: pulumi.decodeOptionalInput(
        map['hardwareType'],
        pulumi.decodeString,
      ),
      sqlPurchasingModel: pulumi.decodeOptionalInput(
        map['sqlPurchasingModel'],
        pulumi.decodeString,
      ),
      sqlServiceTier: pulumi.decodeOptionalInput(
        map['sqlServiceTier'],
        pulumi.decodeString,
      ),
      zoneRedundancyAvailable: pulumi.decodeOptionalInput(
        map['zoneRedundancyAvailable'],
        pulumi.decodeBool,
      ),
    );
  }
}
