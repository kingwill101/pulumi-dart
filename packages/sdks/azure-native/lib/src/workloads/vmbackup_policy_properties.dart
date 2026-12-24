import 'package:pulumi/pulumi.dart' as pulumi;

import 'instant_rpadditional_details.dart';
import 'log_schedule_policy.dart';
import 'long_term_retention_policy.dart';
import 'long_term_schedule_policy.dart';
import 'simple_retention_policy.dart';
import 'simple_schedule_policy.dart';
import 'simple_schedule_policy_v2.dart';
import 'tiering_policy.dart';

/// Defines the policy properties for virtual machine backup.
class const VMBackupPolicyProperties({
  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'AzureIaasVM'.
  required final pulumi.Input<String> backupManagementType,

  /// Instant recovery point additional details.
  final pulumi.Input<InstantRPAdditionalDetails?>? instantRPDetails,

  /// Instant RP retention policy range in days
  final pulumi.Input<int?>? instantRpRetentionRangeInDays,

  /// The name of the VM Backup policy.
  required final pulumi.Input<String> name,

  /// The policy type.
  final pulumi.Input<dynamic>? policyType,

  /// Number of items associated with this policy.
  final pulumi.Input<int?>? protectedItemsCount,

  /// ResourceGuard Operation Requests
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Retention policy with the details on backup copy retention ranges.
  final pulumi.Input<dynamic>? retentionPolicy,

  /// Backup schedule specified as part of backup policy.
  final pulumi.Input<dynamic>? schedulePolicy,

  /// Tiering policy to automatically move RPs to another tier
  /// Key is Target Tier, defined in RecoveryPointTierType enum.
  /// Tiering policy specifies the criteria to move RP to the target tier.
  final pulumi.Input<Map<String, TieringPolicy>?>? tieringPolicy,

  /// Time zone optional input as string. For example: "Pacific Standard Time".
  final pulumi.Input<String?>? timeZone,
}) {
  /// Typed view of [retentionPolicy].
  pulumi.Output<VMBackupPolicyPropertiesRetentionPolicyUnion?>?
  get retentionPolicyValue => switch (retentionPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<VMBackupPolicyPropertiesRetentionPolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : VMBackupPolicyPropertiesRetentionPolicyUnion.fromValue(value),
      ),
  };

  /// Typed view of [schedulePolicy].
  pulumi.Output<VMBackupPolicyPropertiesSchedulePolicyUnion?>?
  get schedulePolicyValue => switch (schedulePolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<VMBackupPolicyPropertiesSchedulePolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : VMBackupPolicyPropertiesSchedulePolicyUnion.fromValue(value),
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
      'name': name,
      'policyType': ?policyType,
      'protectedItemsCount': ?protectedItemsCount,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'retentionPolicy': ?retentionPolicy,
      'schedulePolicy': ?schedulePolicy,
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
sealed class VMBackupPolicyPropertiesRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VMBackupPolicyPropertiesRetentionPolicyUnion item => item,
    LongTermRetentionPolicy item =>
      VMBackupPolicyPropertiesRetentionPolicyUnionAsLongTermRetentionPolicy(
        item,
      ),
    SimpleRetentionPolicy item =>
      VMBackupPolicyPropertiesRetentionPolicyUnionAsSimpleRetentionPolicy(item),
    Map map => pulumi.decodeObject(
      map,
      VMBackupPolicyPropertiesRetentionPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid VMBackupPolicyPropertiesRetentionPolicyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['retentionPolicyType']) {
        'LongTermRetentionPolicy' =>
          VMBackupPolicyPropertiesRetentionPolicyUnionAsLongTermRetentionPolicy(
            LongTermRetentionPolicy.fromMap(map),
          ),
        'SimpleRetentionPolicy' =>
          VMBackupPolicyPropertiesRetentionPolicyUnionAsSimpleRetentionPolicy(
            SimpleRetentionPolicy.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown VMBackupPolicyPropertiesRetentionPolicyUnion discriminator',
        ),
      };
}

final class const VMBackupPolicyPropertiesRetentionPolicyUnionAsLongTermRetentionPolicy(
  final LongTermRetentionPolicy value,
) extends VMBackupPolicyPropertiesRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const VMBackupPolicyPropertiesRetentionPolicyUnionAsSimpleRetentionPolicy(
  final SimpleRetentionPolicy value,
) extends VMBackupPolicyPropertiesRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'schedulePolicyType' wire property.
sealed class VMBackupPolicyPropertiesSchedulePolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VMBackupPolicyPropertiesSchedulePolicyUnion item => item,
    LogSchedulePolicy item =>
      VMBackupPolicyPropertiesSchedulePolicyUnionAsLogSchedulePolicy(item),
    LongTermSchedulePolicy item =>
      VMBackupPolicyPropertiesSchedulePolicyUnionAsLongTermSchedulePolicy(item),
    SimpleSchedulePolicy item =>
      VMBackupPolicyPropertiesSchedulePolicyUnionAsSimpleSchedulePolicy(item),
    SimpleSchedulePolicyV2 item =>
      VMBackupPolicyPropertiesSchedulePolicyUnionAsSimpleSchedulePolicyV2(item),
    Map map => pulumi.decodeObject(
      map,
      VMBackupPolicyPropertiesSchedulePolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid VMBackupPolicyPropertiesSchedulePolicyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['schedulePolicyType']) {
        'LogSchedulePolicy' =>
          VMBackupPolicyPropertiesSchedulePolicyUnionAsLogSchedulePolicy(
            LogSchedulePolicy.fromMap(map),
          ),
        'LongTermSchedulePolicy' =>
          VMBackupPolicyPropertiesSchedulePolicyUnionAsLongTermSchedulePolicy(
            LongTermSchedulePolicy.fromMap(map),
          ),
        'SimpleSchedulePolicy' =>
          VMBackupPolicyPropertiesSchedulePolicyUnionAsSimpleSchedulePolicy(
            SimpleSchedulePolicy.fromMap(map),
          ),
        'SimpleSchedulePolicyV2' =>
          VMBackupPolicyPropertiesSchedulePolicyUnionAsSimpleSchedulePolicyV2(
            SimpleSchedulePolicyV2.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown VMBackupPolicyPropertiesSchedulePolicyUnion discriminator',
        ),
      };
}

final class const VMBackupPolicyPropertiesSchedulePolicyUnionAsLogSchedulePolicy(
  final LogSchedulePolicy value,
) extends VMBackupPolicyPropertiesSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LogSchedulePolicy',
    ...value.toMap(),
  };
}

final class const VMBackupPolicyPropertiesSchedulePolicyUnionAsLongTermSchedulePolicy(
  final LongTermSchedulePolicy value,
) extends VMBackupPolicyPropertiesSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LongTermSchedulePolicy',
    ...value.toMap(),
  };
}

final class const VMBackupPolicyPropertiesSchedulePolicyUnionAsSimpleSchedulePolicy(
  final SimpleSchedulePolicy value,
) extends VMBackupPolicyPropertiesSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicy',
    ...value.toMap(),
  };
}

final class const VMBackupPolicyPropertiesSchedulePolicyUnionAsSimpleSchedulePolicyV2(
  final SimpleSchedulePolicyV2 value,
) extends VMBackupPolicyPropertiesSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicyV2',
    ...value.toMap(),
  };
}
