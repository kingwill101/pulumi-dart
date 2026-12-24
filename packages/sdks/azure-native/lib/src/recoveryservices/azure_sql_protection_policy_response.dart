import 'package:pulumi/pulumi.dart' as pulumi;

import 'long_term_retention_policy_response.dart';
import 'simple_retention_policy_response.dart';

/// Azure SQL workload-specific backup policy.
class const AzureSqlProtectionPolicyResponse({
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
  /// Typed view of [retentionPolicy].
  pulumi.Output<AzureSqlProtectionPolicyResponseRetentionPolicyUnion?>?
  get retentionPolicyValue => switch (retentionPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzureSqlProtectionPolicyResponseRetentionPolicyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzureSqlProtectionPolicyResponseRetentionPolicyUnion.fromValue(
                value,
              ),
      ),
  };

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
sealed class AzureSqlProtectionPolicyResponseRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureSqlProtectionPolicyResponseRetentionPolicyUnion item => item,
    LongTermRetentionPolicyResponse item =>
      AzureSqlProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        item,
      ),
    SimpleRetentionPolicyResponse item =>
      AzureSqlProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureSqlProtectionPolicyResponseRetentionPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureSqlProtectionPolicyResponseRetentionPolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['retentionPolicyType']) {
    'LongTermRetentionPolicy' =>
      AzureSqlProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        LongTermRetentionPolicyResponse.fromMap(map),
      ),
    'SimpleRetentionPolicy' =>
      AzureSqlProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        SimpleRetentionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureSqlProtectionPolicyResponseRetentionPolicyUnion discriminator',
    ),
  };
}

final class const AzureSqlProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
  final LongTermRetentionPolicyResponse value,
) extends AzureSqlProtectionPolicyResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const AzureSqlProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
  final SimpleRetentionPolicyResponse value,
) extends AzureSqlProtectionPolicyResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}
