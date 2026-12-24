// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL managed instance assessment settings V3.
class const SqlMiSettingsV3Response({
  /// Gets or sets the azure PAAS SQL instance type.
  final pulumi.Input<String?>? azureSqlInstanceType,

  /// Gets or sets the azure SQL service tier.
  final pulumi.Input<String?>? azureSqlServiceTier,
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
        pulumi.decodeString,
      ),
      azureSqlServiceTier: pulumi.decodeOptionalInput(
        map['azureSqlServiceTier'],
        pulumi.decodeString,
      ),
    );
  }
}
