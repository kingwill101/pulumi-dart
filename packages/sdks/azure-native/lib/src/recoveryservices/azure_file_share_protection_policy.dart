import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_schedule_policy.dart';
import 'long_term_retention_policy.dart';
import 'long_term_schedule_policy.dart';
import 'simple_retention_policy.dart';
import 'simple_schedule_policy.dart';
import 'simple_schedule_policy_v2.dart';
import 'vault_retention_policy.dart';

/// AzureStorage backup policy.
class const AzureFileShareProtectionPolicy({
  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'AzureStorage'.
  required final pulumi.Input<String> backupManagementType,

  /// Number of items associated with this policy.
  final pulumi.Input<int?>? protectedItemsCount,

  /// ResourceGuard Operation Requests
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Retention policy with the details on backup copy retention ranges.
  final pulumi.Input<dynamic>? retentionPolicy,

  /// Backup schedule specified as part of backup policy.
  final pulumi.Input<dynamic>? schedulePolicy,

  /// TimeZone optional input as string. For example: TimeZone = "Pacific Standard Time".
  final pulumi.Input<String?>? timeZone,

  /// Retention policy with the details on hardened backup copy retention ranges.
  final pulumi.Input<VaultRetentionPolicy?>? vaultRetentionPolicy,

  /// Type of workload for the backup management
  final pulumi.Input<dynamic>? workLoadType,
}) {
  /// Typed view of [retentionPolicy].
  pulumi.Output<AzureFileShareProtectionPolicyRetentionPolicyUnion?>?
  get retentionPolicyValue => switch (retentionPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzureFileShareProtectionPolicyRetentionPolicyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzureFileShareProtectionPolicyRetentionPolicyUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [schedulePolicy].
  pulumi.Output<AzureFileShareProtectionPolicySchedulePolicyUnion?>?
  get schedulePolicyValue => switch (schedulePolicy) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<AzureFileShareProtectionPolicySchedulePolicyUnion?>(
            input,
            (value) => value == null
                ? null
                : AzureFileShareProtectionPolicySchedulePolicyUnion.fromValue(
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
      'schedulePolicy': ?schedulePolicy,
      'timeZone': ?timeZone,
      'vaultRetentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VaultRetentionPolicy,
            Map<String, dynamic>
          >(vaultRetentionPolicy, (value) => value.toMap()),
      'workLoadType': ?workLoadType,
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
      schedulePolicy: pulumi.decodeOptionalInput(
        map['schedulePolicy'],
        (value) => value,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      vaultRetentionPolicy: pulumi.decodeOptionalObjectInput(
        map['vaultRetentionPolicy'],
        VaultRetentionPolicy.fromMap,
      ),
      workLoadType: pulumi.decodeOptionalInput(
        map['workLoadType'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'retentionPolicyType' wire property.
sealed class AzureFileShareProtectionPolicyRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureFileShareProtectionPolicyRetentionPolicyUnion item => item,
    LongTermRetentionPolicy item =>
      AzureFileShareProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
        item,
      ),
    SimpleRetentionPolicy item =>
      AzureFileShareProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureFileShareProtectionPolicyRetentionPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureFileShareProtectionPolicyRetentionPolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['retentionPolicyType']) {
    'LongTermRetentionPolicy' =>
      AzureFileShareProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
        LongTermRetentionPolicy.fromMap(map),
      ),
    'SimpleRetentionPolicy' =>
      AzureFileShareProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
        SimpleRetentionPolicy.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureFileShareProtectionPolicyRetentionPolicyUnion discriminator',
    ),
  };
}

final class const AzureFileShareProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
  final LongTermRetentionPolicy value,
) extends AzureFileShareProtectionPolicyRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const AzureFileShareProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
  final SimpleRetentionPolicy value,
) extends AzureFileShareProtectionPolicyRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'schedulePolicyType' wire property.
sealed class AzureFileShareProtectionPolicySchedulePolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureFileShareProtectionPolicySchedulePolicyUnion item => item,
    LogSchedulePolicy item =>
      AzureFileShareProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(
        item,
      ),
    LongTermSchedulePolicy item =>
      AzureFileShareProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(
        item,
      ),
    SimpleSchedulePolicy item =>
      AzureFileShareProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(
        item,
      ),
    SimpleSchedulePolicyV2 item =>
      AzureFileShareProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureFileShareProtectionPolicySchedulePolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureFileShareProtectionPolicySchedulePolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['schedulePolicyType']) {
    'LogSchedulePolicy' =>
      AzureFileShareProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(
        LogSchedulePolicy.fromMap(map),
      ),
    'LongTermSchedulePolicy' =>
      AzureFileShareProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(
        LongTermSchedulePolicy.fromMap(map),
      ),
    'SimpleSchedulePolicy' =>
      AzureFileShareProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(
        SimpleSchedulePolicy.fromMap(map),
      ),
    'SimpleSchedulePolicyV2' =>
      AzureFileShareProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(
        SimpleSchedulePolicyV2.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureFileShareProtectionPolicySchedulePolicyUnion discriminator',
    ),
  };
}

final class const AzureFileShareProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(
  final LogSchedulePolicy value,
) extends AzureFileShareProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LogSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureFileShareProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(
  final LongTermSchedulePolicy value,
) extends AzureFileShareProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LongTermSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureFileShareProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(
  final SimpleSchedulePolicy value,
) extends AzureFileShareProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureFileShareProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(
  final SimpleSchedulePolicyV2 value,
) extends AzureFileShareProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicyV2',
    ...value.toMap(),
  };
}
