import 'package:pulumi/pulumi.dart' as pulumi;

import 'long_term_retention_policy.dart';
import 'simple_retention_policy.dart';

/// Azure SQL workload-specific backup policy.
class const AzureSqlProtectionPolicy({
  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'AzureSql'.
  required final pulumi.Input<String> backupManagementType,

  /// Number of items associated with this policy.
  final pulumi.Input<int?>? protectedItemsCount,

  /// ResourceGuard Operation Requests
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Retention policy details.
  final pulumi.Input<dynamic>? retentionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': backupManagementType,
      'protectedItemsCount': ?protectedItemsCount,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'retentionPolicy': ?retentionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupManagementType: pulumi.decodeInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      protectedItemsCount: pulumi.decodeOptionalInput(
        map['protectedItemsCount'],
        pulumi.decodeInt,
      ),
      resourceGuardOperationRequests: pulumi.decodeOptionalInput(
        map['resourceGuardOperationRequests'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      retentionPolicy: pulumi.decodeOptionalInput(
        map['retentionPolicy'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'retentionPolicyType' wire property.
sealed class AzureSqlProtectionPolicyRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['retentionPolicyType']) {
        'LongTermRetentionPolicy' =>
          AzureSqlProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
            LongTermRetentionPolicy.fromMap(map),
          ),
        'SimpleRetentionPolicy' =>
          AzureSqlProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
            SimpleRetentionPolicy.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown AzureSqlProtectionPolicyRetentionPolicyUnion discriminator',
        ),
      };
}

final class const AzureSqlProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
  final LongTermRetentionPolicy value,
) extends AzureSqlProtectionPolicyRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const AzureSqlProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
  final SimpleRetentionPolicy value,
) extends AzureSqlProtectionPolicyRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}
