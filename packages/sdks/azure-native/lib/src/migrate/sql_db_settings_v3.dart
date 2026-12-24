// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL database assessment settings V3.
class const SqlDbSettingsV3({
  /// Gets or sets the azure SQL compute tier.
  final pulumi.Input<dynamic>? azureSqlComputeTier,

  /// Gets or sets the azure PAAS SQL instance type.
  final pulumi.Input<dynamic>? azureSqlDataBaseType,

  /// Gets or sets the azure SQL purchase model.
  final pulumi.Input<dynamic>? azureSqlPurchaseModel,

  /// Gets or sets the azure SQL service tier.
  final pulumi.Input<dynamic>? azureSqlServiceTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureSqlComputeTier': ?azureSqlComputeTier,
      'azureSqlDataBaseType': ?azureSqlDataBaseType,
      'azureSqlPurchaseModel': ?azureSqlPurchaseModel,
      'azureSqlServiceTier': ?azureSqlServiceTier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureSqlComputeTier: pulumi.decodeOptionalInput(
        map['azureSqlComputeTier'],
        (value) => value,
      ),
      azureSqlDataBaseType: pulumi.decodeOptionalInput(
        map['azureSqlDataBaseType'],
        (value) => value,
      ),
      azureSqlPurchaseModel: pulumi.decodeOptionalInput(
        map['azureSqlPurchaseModel'],
        (value) => value,
      ),
      azureSqlServiceTier: pulumi.decodeOptionalInput(
        map['azureSqlServiceTier'],
        (value) => value,
      ),
    );
  }
}
