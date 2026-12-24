// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Soft delete Settings of vault
class const SoftDeleteSettings({
  final pulumi.Input<dynamic>? enhancedSecurityState,

  /// Soft delete retention period in days
  final pulumi.Input<int?>? softDeleteRetentionPeriodInDays,
  final pulumi.Input<dynamic>? softDeleteState,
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
        (value) => value,
      ),
      softDeleteRetentionPeriodInDays: pulumi.decodeOptionalInput(
        map['softDeleteRetentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      softDeleteState: pulumi.decodeOptionalInput(
        map['softDeleteState'],
        (value) => value,
      ),
    );
  }
}
