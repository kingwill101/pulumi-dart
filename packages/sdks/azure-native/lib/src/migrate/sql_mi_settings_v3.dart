// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL managed instance assessment settings V3.
class const SqlMiSettingsV3({
  /// Gets or sets the azure PAAS SQL instance type.
  final pulumi.Input<dynamic>? azureSqlInstanceType,

  /// Gets or sets the azure SQL service tier.
  final pulumi.Input<dynamic>? azureSqlServiceTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureSqlInstanceType': ?azureSqlInstanceType,
      'azureSqlServiceTier': ?azureSqlServiceTier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureSqlInstanceType: pulumi.decodeOptionalInput(
        map['azureSqlInstanceType'],
        (value) => value,
      ),
      azureSqlServiceTier: pulumi.decodeOptionalInput(
        map['azureSqlServiceTier'],
        (value) => value,
      ),
    );
  }
}
