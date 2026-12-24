import 'package:pulumi/pulumi.dart' as pulumi;

import 'instant_rpadditional_details_response.dart';
import 'log_schedule_policy_response.dart';
import 'long_term_retention_policy_response.dart';
import 'long_term_schedule_policy_response.dart';
import 'simple_retention_policy_response.dart';
import 'simple_schedule_policy_response.dart';
import 'simple_schedule_policy_v2_response.dart';
import 'tiering_policy_response.dart';

/// Defines the policy properties for virtual machine backup.
class const VMBackupPolicyPropertiesResponse({
  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'AzureIaasVM'.
  required final pulumi.Input<String> backupManagementType,

  /// Instant recovery point additional details.
  final pulumi.Input<InstantRPAdditionalDetailsResponse?>? instantRPDetails,

  /// Instant RP retention policy range in days
  final pulumi.Input<int?>? instantRpRetentionRangeInDays,

  /// The name of the VM Backup policy.
  required final pulumi.Input<String> name,

  /// The policy type.
  final pulumi.Input<String?>? policyType,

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
  final pulumi.Input<Map<String, TieringPolicyResponse>?>? tieringPolicy,

  /// Time zone optional input as string. For example: "Pacific Standard Time".
  final pulumi.Input<String?>? timeZone,
}) {
  /// Typed view of [retentionPolicy].
  pulumi.Output<VMBackupPolicyPropertiesResponseRetentionPolicyUnion?>?
  get retentionPolicyValue => switch (retentionPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        VMBackupPolicyPropertiesResponseRetentionPolicyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : VMBackupPolicyPropertiesResponseRetentionPolicyUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [schedulePolicy].
  pulumi.Output<VMBackupPolicyPropertiesResponseSchedulePolicyUnion?>?
  get schedulePolicyValue => switch (schedulePolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        VMBackupPolicyPropertiesResponseSchedulePolicyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : VMBackupPolicyPropertiesResponseSchedulePolicyUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': backupManagementType,
      'instantRPDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InstantRPAdditionalDetailsResponse,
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
        InstantRPAdditionalDetailsResponse.fromMap,
      ),
      instantRpRetentionRangeInDays: pulumi.decodeOptionalInput(
        map['instantRpRetentionRangeInDays'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyType: pulumi.decodeOptionalInput(
        map['policyType'],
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
      tieringPolicy: pulumi.decodeOptionalInput(
        map['tieringPolicy'],
        (value) => pulumi.decodeObjectMap(value, TieringPolicyResponse.fromMap),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'retentionPolicyType' wire property.
sealed class VMBackupPolicyPropertiesResponseRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VMBackupPolicyPropertiesResponseRetentionPolicyUnion item => item,
    LongTermRetentionPolicyResponse item =>
      VMBackupPolicyPropertiesResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        item,
      ),
    SimpleRetentionPolicyResponse item =>
      VMBackupPolicyPropertiesResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      VMBackupPolicyPropertiesResponseRetentionPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid VMBackupPolicyPropertiesResponseRetentionPolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['retentionPolicyType']) {
    'LongTermRetentionPolicy' =>
      VMBackupPolicyPropertiesResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        LongTermRetentionPolicyResponse.fromMap(map),
      ),
    'SimpleRetentionPolicy' =>
      VMBackupPolicyPropertiesResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        SimpleRetentionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown VMBackupPolicyPropertiesResponseRetentionPolicyUnion discriminator',
    ),
  };
}

final class const VMBackupPolicyPropertiesResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
  final LongTermRetentionPolicyResponse value,
) extends VMBackupPolicyPropertiesResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const VMBackupPolicyPropertiesResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
  final SimpleRetentionPolicyResponse value,
) extends VMBackupPolicyPropertiesResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'schedulePolicyType' wire property.
sealed class VMBackupPolicyPropertiesResponseSchedulePolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VMBackupPolicyPropertiesResponseSchedulePolicyUnion item => item,
    LogSchedulePolicyResponse item =>
      VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
        item,
      ),
    LongTermSchedulePolicyResponse item =>
      VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
        item,
      ),
    SimpleSchedulePolicyResponse item =>
      VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
        item,
      ),
    SimpleSchedulePolicyV2Response item =>
      VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      VMBackupPolicyPropertiesResponseSchedulePolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid VMBackupPolicyPropertiesResponseSchedulePolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['schedulePolicyType']) {
    'LogSchedulePolicy' =>
      VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
        LogSchedulePolicyResponse.fromMap(map),
      ),
    'LongTermSchedulePolicy' =>
      VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
        LongTermSchedulePolicyResponse.fromMap(map),
      ),
    'SimpleSchedulePolicy' =>
      VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
        SimpleSchedulePolicyResponse.fromMap(map),
      ),
    'SimpleSchedulePolicyV2' =>
      VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
        SimpleSchedulePolicyV2Response.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown VMBackupPolicyPropertiesResponseSchedulePolicyUnion discriminator',
    ),
  };
}

final class const VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
  final LogSchedulePolicyResponse value,
) extends VMBackupPolicyPropertiesResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LogSchedulePolicy',
    ...value.toMap(),
  };
}

final class const VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
  final LongTermSchedulePolicyResponse value,
) extends VMBackupPolicyPropertiesResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LongTermSchedulePolicy',
    ...value.toMap(),
  };
}

final class const VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
  final SimpleSchedulePolicyResponse value,
) extends VMBackupPolicyPropertiesResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicy',
    ...value.toMap(),
  };
}

final class const VMBackupPolicyPropertiesResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
  final SimpleSchedulePolicyV2Response value,
) extends VMBackupPolicyPropertiesResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicyV2',
    ...value.toMap(),
  };
}
