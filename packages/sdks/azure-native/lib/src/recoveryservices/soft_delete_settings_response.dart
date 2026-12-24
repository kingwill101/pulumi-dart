// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Soft delete Settings of vault
class const SoftDeleteSettingsResponse({
  final pulumi.Input<String?>? enhancedSecurityState,

  /// Soft delete retention period in days
  final pulumi.Input<int?>? softDeleteRetentionPeriodInDays,
  final pulumi.Input<String?>? softDeleteState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enhancedSecurityState': ?enhancedSecurityState,
      'softDeleteRetentionPeriodInDays': ?softDeleteRetentionPeriodInDays,
      'softDeleteState': ?softDeleteState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enhancedSecurityState: pulumi.decodeOptionalInput(
        map['enhancedSecurityState'],
        pulumi.decodeString,
      ),
      softDeleteRetentionPeriodInDays: pulumi.decodeOptionalInput(
        map['softDeleteRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      softDeleteState: pulumi.decodeOptionalInput(
        map['softDeleteState'],
        pulumi.decodeString,
      ),
    );
  }
}
