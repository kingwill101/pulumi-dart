import 'package:pulumi/pulumi.dart' as pulumi;

import 'instant_rpadditional_details.dart';
import 'log_schedule_policy.dart';
import 'long_term_retention_policy.dart';
import 'long_term_schedule_policy.dart';
import 'simple_retention_policy.dart';
import 'simple_schedule_policy.dart';
import 'simple_schedule_policy_v2.dart';
import 'tiering_policy.dart';

/// IaaS VM workload-specific backup policy.
class const AzureIaaSVMProtectionPolicy({
  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'AzureIaasVM'.
  required final pulumi.Input<String> backupManagementType,
  final pulumi.Input<InstantRPAdditionalDetails?>? instantRPDetails,

  /// Instant RP retention policy range in days
  final pulumi.Input<int?>? instantRpRetentionRangeInDays,
  final pulumi.Input<dynamic>? policyType,

  /// Number of items associated with this policy.
  final pulumi.Input<int?>? protectedItemsCount,

  /// ResourceGuard Operation Requests
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Retention policy with the details on backup copy retention ranges.
  final pulumi.Input<dynamic>? retentionPolicy,

  /// Backup schedule specified as part of backup policy.
  final pulumi.Input<dynamic>? schedulePolicy,
  final pulumi.Input<dynamic>? snapshotConsistencyType,

  /// Tiering policy to automatically move RPs to another tier
  /// Key is Target Tier, defined in RecoveryPointTierType enum.
  /// Tiering policy specifies the criteria to move RP to the target tier.
  final pulumi.Input<Map<String, TieringPolicy>?>? tieringPolicy,

  /// TimeZone optional input as string. For example: TimeZone = "Pacific Standard Time".
  final pulumi.Input<String?>? timeZone,
}) {
  /// Typed view of [retentionPolicy].
  pulumi.Output<AzureIaaSVMProtectionPolicyRetentionPolicyUnion?>?
  get retentionPolicyValue => switch (retentionPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AzureIaaSVMProtectionPolicyRetentionPolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : AzureIaaSVMProtectionPolicyRetentionPolicyUnion.fromValue(value),
      ),
  };

  /// Typed view of [schedulePolicy].
  pulumi.Output<AzureIaaSVMProtectionPolicySchedulePolicyUnion?>?
  get schedulePolicyValue => switch (schedulePolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AzureIaaSVMProtectionPolicySchedulePolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : AzureIaaSVMProtectionPolicySchedulePolicyUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': backupManagementType,
      'instantRPDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InstantRPAdditionalDetails,
            Map<String, dynamic>
          >(instantRPDetails, (value) => value.toMap()),
      'instantRpRetentionRangeInDays': ?instantRpRetentionRangeInDays,
      'policyType': ?policyType,
      'protectedItemsCount': ?protectedItemsCount,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'retentionPolicy': ?retentionPolicy,
      'schedulePolicy': ?schedulePolicy,
      'snapshotConsistencyType': ?snapshotConsistencyType,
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
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupManagementType: pulumi.decodeInput(
        map['backupManagementType'],
        pulumi.decodeString,
      ),
      instantRPDetails: pulumi.decodeOptionalObjectInput(
        map['instantRPDetails'],
        InstantRPAdditionalDetails.fromMap,
      ),
      instantRpRetentionRangeInDays: pulumi.decodeOptionalInput(
        map['instantRpRetentionRangeInDays'],
        pulumi.decodeInt,
      ),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
        (value) => value,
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
      snapshotConsistencyType: pulumi.decodeOptionalInput(
        map['snapshotConsistencyType'],
        (value) => value,
      ),
      tieringPolicy: pulumi.decodeOptionalInput(
        map['tieringPolicy'],
        (value) => pulumi.decodeObjectMap(value, TieringPolicy.fromMap),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'retentionPolicyType' wire property.
sealed class AzureIaaSVMProtectionPolicyRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureIaaSVMProtectionPolicyRetentionPolicyUnion item => item,
    LongTermRetentionPolicy item =>
      AzureIaaSVMProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
        item,
      ),
    SimpleRetentionPolicy item =>
      AzureIaaSVMProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureIaaSVMProtectionPolicyRetentionPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureIaaSVMProtectionPolicyRetentionPolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['retentionPolicyType']) {
    'LongTermRetentionPolicy' =>
      AzureIaaSVMProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
        LongTermRetentionPolicy.fromMap(map),
      ),
    'SimpleRetentionPolicy' =>
      AzureIaaSVMProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
        SimpleRetentionPolicy.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureIaaSVMProtectionPolicyRetentionPolicyUnion discriminator',
    ),
  };
}

final class const AzureIaaSVMProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
  final LongTermRetentionPolicy value,
) extends AzureIaaSVMProtectionPolicyRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const AzureIaaSVMProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
  final SimpleRetentionPolicy value,
) extends AzureIaaSVMProtectionPolicyRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'schedulePolicyType' wire property.
sealed class AzureIaaSVMProtectionPolicySchedulePolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureIaaSVMProtectionPolicySchedulePolicyUnion item => item,
    LogSchedulePolicy item =>
      AzureIaaSVMProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(item),
    LongTermSchedulePolicy item =>
      AzureIaaSVMProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(
        item,
      ),
    SimpleSchedulePolicy item =>
      AzureIaaSVMProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(
        item,
      ),
    SimpleSchedulePolicyV2 item =>
      AzureIaaSVMProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureIaaSVMProtectionPolicySchedulePolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureIaaSVMProtectionPolicySchedulePolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['schedulePolicyType']) {
    'LogSchedulePolicy' =>
      AzureIaaSVMProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(
        LogSchedulePolicy.fromMap(map),
      ),
    'LongTermSchedulePolicy' =>
      AzureIaaSVMProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(
        LongTermSchedulePolicy.fromMap(map),
      ),
    'SimpleSchedulePolicy' =>
      AzureIaaSVMProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(
        SimpleSchedulePolicy.fromMap(map),
      ),
    'SimpleSchedulePolicyV2' =>
      AzureIaaSVMProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(
        SimpleSchedulePolicyV2.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureIaaSVMProtectionPolicySchedulePolicyUnion discriminator',
    ),
  };
}

final class const AzureIaaSVMProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(
  final LogSchedulePolicy value,
) extends AzureIaaSVMProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LogSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureIaaSVMProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(
  final LongTermSchedulePolicy value,
) extends AzureIaaSVMProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LongTermSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureIaaSVMProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(
  final SimpleSchedulePolicy value,
) extends AzureIaaSVMProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureIaaSVMProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(
  final SimpleSchedulePolicyV2 value,
) extends AzureIaaSVMProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicyV2',
    ...value.toMap(),
  };
}
