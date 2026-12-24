// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL database assessment settings V3.
class const SqlDbSettingsV3Response({
  /// Gets or sets the azure SQL compute tier.
  final pulumi.Input<String?>? azureSqlComputeTier,

  /// Gets or sets the azure PAAS SQL instance type.
  final pulumi.Input<String?>? azureSqlDataBaseType,

  /// Gets or sets the azure SQL purchase model.
  final pulumi.Input<String?>? azureSqlPurchaseModel,

  /// Gets or sets the azure SQL service tier.
  final pulumi.Input<String?>? azureSqlServiceTier,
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
        pulumi.decodeString,
      ),
      azureSqlDataBaseType: pulumi.decodeOptionalInput(
        map['azureSqlDataBaseType'],
        pulumi.decodeString,
      ),
      azureSqlPurchaseModel: pulumi.decodeOptionalInput(
        map['azureSqlPurchaseModel'],
        pulumi.decodeString,
      ),
      azureSqlServiceTier: pulumi.decodeOptionalInput(
        map['azureSqlServiceTier'],
        pulumi.decodeString,
      ),
    );
  }
}
