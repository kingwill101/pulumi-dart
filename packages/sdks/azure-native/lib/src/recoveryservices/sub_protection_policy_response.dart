import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_schedule_policy_response.dart';
import 'long_term_retention_policy_response.dart';
import 'long_term_schedule_policy_response.dart';
import 'simple_retention_policy_response.dart';
import 'simple_schedule_policy_response.dart';
import 'simple_schedule_policy_v2_response.dart';
import 'snapshot_backup_additional_details_response.dart';
import 'tiering_policy_response.dart';

/// Sub-protection policy which includes schedule and retention
class const SubProtectionPolicyResponse({
  /// Type of backup policy type
  final pulumi.Input<String?>? policyType,

  /// Retention policy with the details on backup copy retention ranges.
  final pulumi.Input<dynamic>? retentionPolicy,

  /// Backup schedule specified as part of backup policy.
  final pulumi.Input<dynamic>? schedulePolicy,

  /// Snapshot Backup related fields for WorkloadType SaPHanaSystem
  final pulumi.Input<SnapshotBackupAdditionalDetailsResponse?>?
  snapshotBackupAdditionalDetails,

  /// Tiering policy to automatically move RPs to another tier.
  /// Key is Target Tier, defined in RecoveryPointTierType enum.
  /// Tiering policy specifies the criteria to move RP to the target tier.
  final pulumi.Input<Map<String, TieringPolicyResponse>?>? tieringPolicy,
}) {
  /// Typed view of [retentionPolicy].
  pulumi.Output<SubProtectionPolicyResponseRetentionPolicyUnion?>?
  get retentionPolicyValue => switch (retentionPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SubProtectionPolicyResponseRetentionPolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : SubProtectionPolicyResponseRetentionPolicyUnion.fromValue(value),
      ),
  };

  /// Typed view of [schedulePolicy].
  pulumi.Output<SubProtectionPolicyResponseSchedulePolicyUnion?>?
  get schedulePolicyValue => switch (schedulePolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SubProtectionPolicyResponseSchedulePolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : SubProtectionPolicyResponseSchedulePolicyUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyType': ?policyType,
      'retentionPolicy': ?retentionPolicy,
      'schedulePolicy': ?schedulePolicy,
      'snapshotBackupAdditionalDetails':
          ?pulumi.Input.mapOptionalInputValue<
            SnapshotBackupAdditionalDetailsResponse,
            Map<String, dynamic>
          >(snapshotBackupAdditionalDetails, (value) => value.toMap()),
      'tieringPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, TieringPolicyResponse>,
            Map<String, Map<String, dynamic>>
          >(
            tieringPolicy,
            (value) =>
                pulumi.Input.encodeMapValues<
                  TieringPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        pulumi.decodeString,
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
        SnapshotBackupAdditionalDetailsResponse.fromMap,
      ),
      tieringPolicy: pulumi.decodeOptionalInput(
        map['tieringPolicy'],
        (value) => pulumi.decodeObjectMap(value, TieringPolicyResponse.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'retentionPolicyType' wire property.
sealed class SubProtectionPolicyResponseRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SubProtectionPolicyResponseRetentionPolicyUnion item => item,
    LongTermRetentionPolicyResponse item =>
      SubProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        item,
      ),
    SimpleRetentionPolicyResponse item =>
      SubProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SubProtectionPolicyResponseRetentionPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SubProtectionPolicyResponseRetentionPolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['retentionPolicyType']) {
    'LongTermRetentionPolicy' =>
      SubProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        LongTermRetentionPolicyResponse.fromMap(map),
      ),
    'SimpleRetentionPolicy' =>
      SubProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        SimpleRetentionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SubProtectionPolicyResponseRetentionPolicyUnion discriminator',
    ),
  };
}

final class const SubProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
  final LongTermRetentionPolicyResponse value,
) extends SubProtectionPolicyResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const SubProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
  final SimpleRetentionPolicyResponse value,
) extends SubProtectionPolicyResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'schedulePolicyType' wire property.
sealed class SubProtectionPolicyResponseSchedulePolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SubProtectionPolicyResponseSchedulePolicyUnion item => item,
    LogSchedulePolicyResponse item =>
      SubProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
        item,
      ),
    LongTermSchedulePolicyResponse item =>
      SubProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
        item,
      ),
    SimpleSchedulePolicyResponse item =>
      SubProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
        item,
      ),
    SimpleSchedulePolicyV2Response item =>
      SubProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SubProtectionPolicyResponseSchedulePolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SubProtectionPolicyResponseSchedulePolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['schedulePolicyType']) {
    'LogSchedulePolicy' =>
      SubProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
        LogSchedulePolicyResponse.fromMap(map),
      ),
    'LongTermSchedulePolicy' =>
      SubProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
        LongTermSchedulePolicyResponse.fromMap(map),
      ),
    'SimpleSchedulePolicy' =>
      SubProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
        SimpleSchedulePolicyResponse.fromMap(map),
      ),
    'SimpleSchedulePolicyV2' =>
      SubProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
        SimpleSchedulePolicyV2Response.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SubProtectionPolicyResponseSchedulePolicyUnion discriminator',
    ),
  };
}

final class const SubProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
  final LogSchedulePolicyResponse value,
) extends SubProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LogSchedulePolicy',
    ...value.toMap(),
  };
}

final class const SubProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
  final LongTermSchedulePolicyResponse value,
) extends SubProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LongTermSchedulePolicy',
    ...value.toMap(),
  };
}

final class const SubProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
  final SimpleSchedulePolicyResponse value,
) extends SubProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicy',
    ...value.toMap(),
  };
}

final class const SubProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
  final SimpleSchedulePolicyV2Response value,
) extends SubProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicyV2',
    ...value.toMap(),
  };
}
