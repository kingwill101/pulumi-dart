import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_schedule_policy.dart';
import 'long_term_retention_policy.dart';
import 'long_term_schedule_policy.dart';
import 'simple_retention_policy.dart';
import 'simple_schedule_policy.dart';
import 'simple_schedule_policy_v2.dart';
import 'snapshot_backup_additional_details.dart';
import 'tiering_policy.dart';

/// Sub-protection policy which includes schedule and retention
class const SubProtectionPolicy({
  /// Type of backup policy type
  final pulumi.Input<dynamic>? policyType,

  /// Retention policy with the details on backup copy retention ranges.
  final pulumi.Input<dynamic>? retentionPolicy,

  /// Backup schedule specified as part of backup policy.
  final pulumi.Input<dynamic>? schedulePolicy,

  /// Snapshot Backup related fields for WorkloadType SaPHanaSystem
  final pulumi.Input<SnapshotBackupAdditionalDetails?>?
  snapshotBackupAdditionalDetails,

  /// Tiering policy to automatically move RPs to another tier.
  /// Key is Target Tier, defined in RecoveryPointTierType enum.
  /// Tiering policy specifies the criteria to move RP to the target tier.
  final pulumi.Input<Map<String, TieringPolicy>?>? tieringPolicy,
}) {
  /// Typed view of [retentionPolicy].
  pulumi.Output<SubProtectionPolicyRetentionPolicyUnion?>?
  get retentionPolicyValue => switch (retentionPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SubProtectionPolicyRetentionPolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : SubProtectionPolicyRetentionPolicyUnion.fromValue(value),
      ),
  };

  /// Typed view of [schedulePolicy].
  pulumi.Output<SubProtectionPolicySchedulePolicyUnion?>?
  get schedulePolicyValue => switch (schedulePolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SubProtectionPolicySchedulePolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : SubProtectionPolicySchedulePolicyUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyType': ?policyType,
      'retentionPolicy': ?retentionPolicy,
      'schedulePolicy': ?schedulePolicy,
      'snapshotBackupAdditionalDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotBackupAdditionalDetails,
            Map<String, dynamic>
          >(snapshotBackupAdditionalDetails, (value) => value.toMap()),
      'tieringPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, TieringPolicy>,
            Map<String, Map<String, dynamic>>
          >(
            tieringPolicy,
            (value) =>
                pulumi.Input.encodeMapValues<
                  TieringPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        (value) => value,
      ),
      retentionPolicy: pulumi.decodeOptionalInput(
        map['retentionPolicy'],
        (value) => value,
      ),
      schedulePolicy: pulumi.decodeOptionalInput(
        map['schedulePolicy'],
        (value) => value,
      ),
      snapshotBackupAdditionalDetails: pulumi.decodeOptionalObjectInput(
        map['snapshotBackupAdditionalDetails'],
        SnapshotBackupAdditionalDetails.fromMap,
      ),
      tieringPolicy: pulumi.decodeOptionalInput(
        map['tieringPolicy'],
        (value) => pulumi.decodeObjectMap(value, TieringPolicy.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'retentionPolicyType' wire property.
sealed class SubProtectionPolicyRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SubProtectionPolicyRetentionPolicyUnion item => item,
    LongTermRetentionPolicy item =>
      SubProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(item),
    SimpleRetentionPolicy item =>
      SubProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(item),
    Map map => pulumi.decodeObject(
      map,
      SubProtectionPolicyRetentionPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SubProtectionPolicyRetentionPolicyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['retentionPolicyType']) {
        'LongTermRetentionPolicy' =>
          SubProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
            LongTermRetentionPolicy.fromMap(map),
          ),
        'SimpleRetentionPolicy' =>
          SubProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
            SimpleRetentionPolicy.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown SubProtectionPolicyRetentionPolicyUnion discriminator',
        ),
      };
}

final class const SubProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
  final LongTermRetentionPolicy value,
) extends SubProtectionPolicyRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const SubProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
  final SimpleRetentionPolicy value,
) extends SubProtectionPolicyRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'schedulePolicyType' wire property.
sealed class SubProtectionPolicySchedulePolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SubProtectionPolicySchedulePolicyUnion item => item,
    LogSchedulePolicy item =>
      SubProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(item),
    LongTermSchedulePolicy item =>
      SubProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(item),
    SimpleSchedulePolicy item =>
      SubProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(item),
    SimpleSchedulePolicyV2 item =>
      SubProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(item),
    Map map => pulumi.decodeObject(
      map,
      SubProtectionPolicySchedulePolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SubProtectionPolicySchedulePolicyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['schedulePolicyType']) {
        'LogSchedulePolicy' =>
          SubProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(
            LogSchedulePolicy.fromMap(map),
          ),
        'LongTermSchedulePolicy' =>
          SubProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(
            LongTermSchedulePolicy.fromMap(map),
          ),
        'SimpleSchedulePolicy' =>
          SubProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(
            SimpleSchedulePolicy.fromMap(map),
          ),
        'SimpleSchedulePolicyV2' =>
          SubProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(
            SimpleSchedulePolicyV2.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown SubProtectionPolicySchedulePolicyUnion discriminator',
        ),
      };
}

final class const SubProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(
  final LogSchedulePolicy value,
) extends SubProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LogSchedulePolicy',
    ...value.toMap(),
  };
}

final class const SubProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(
  final LongTermSchedulePolicy value,
) extends SubProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LongTermSchedulePolicy',
    ...value.toMap(),
  };
}

final class const SubProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(
  final SimpleSchedulePolicy value,
) extends SubProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicy',
    ...value.toMap(),
  };
}

final class const SubProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(
  final SimpleSchedulePolicyV2 value,
) extends SubProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicyV2',
    ...value.toMap(),
  };
}
