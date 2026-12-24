import 'package:pulumi/pulumi.dart' as pulumi;

import 'instant_rpadditional_details_response.dart';
import 'log_schedule_policy_response.dart';
import 'long_term_retention_policy_response.dart';
import 'long_term_schedule_policy_response.dart';
import 'simple_retention_policy_response.dart';
import 'simple_schedule_policy_response.dart';
import 'simple_schedule_policy_v2_response.dart';
import 'tiering_policy_response.dart';

/// IaaS VM workload-specific backup policy.
class const AzureIaaSVMProtectionPolicyResponse({
  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'AzureIaasVM'.
  required final pulumi.Input<String> backupManagementType,
  final pulumi.Input<InstantRPAdditionalDetailsResponse?>? instantRPDetails,

  /// Instant RP retention policy range in days
  final pulumi.Input<int?>? instantRpRetentionRangeInDays,
  final pulumi.Input<String?>? policyType,

  /// Number of items associated with this policy.
  final pulumi.Input<int?>? protectedItemsCount,

  /// ResourceGuard Operation Requests
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Retention policy with the details on backup copy retention ranges.
  final pulumi.Input<dynamic>? retentionPolicy,

  /// Backup schedule specified as part of backup policy.
  final pulumi.Input<dynamic>? schedulePolicy,
  final pulumi.Input<String?>? snapshotConsistencyType,

  /// Tiering policy to automatically move RPs to another tier
  /// Key is Target Tier, defined in RecoveryPointTierType enum.
  /// Tiering policy specifies the criteria to move RP to the target tier.
  final pulumi.Input<Map<String, TieringPolicyResponse>?>? tieringPolicy,

  /// TimeZone optional input as string. For example: TimeZone = "Pacific Standard Time".
  final pulumi.Input<String?>? timeZone,
}) {
  /// Typed view of [retentionPolicy].
  pulumi.Output<AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnion?>?
  get retentionPolicyValue => switch (retentionPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [schedulePolicy].
  pulumi.Output<AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion?>?
  get schedulePolicyValue => switch (schedulePolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion.fromValue(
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
      'policyType': ?policyType,
      'protectedItemsCount': ?protectedItemsCount,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'retentionPolicy': ?retentionPolicy,
      'schedulePolicy': ?schedulePolicy,
      'snapshotConsistencyType': ?snapshotConsistencyType,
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
      snapshotConsistencyType: pulumi.decodeOptionalInput(
        map['snapshotConsistencyType'],
        pulumi.decodeString,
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
sealed class AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnion item => item,
    LongTermRetentionPolicyResponse item =>
      AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        item,
      ),
    SimpleRetentionPolicyResponse item =>
      AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['retentionPolicyType']) {
    'LongTermRetentionPolicy' =>
      AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        LongTermRetentionPolicyResponse.fromMap(map),
      ),
    'SimpleRetentionPolicy' =>
      AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        SimpleRetentionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnion discriminator',
    ),
  };
}

final class const AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
  final LongTermRetentionPolicyResponse value,
) extends AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
  final SimpleRetentionPolicyResponse value,
) extends AzureIaaSVMProtectionPolicyResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'schedulePolicyType' wire property.
sealed class AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion item => item,
    LogSchedulePolicyResponse item =>
      AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
        item,
      ),
    LongTermSchedulePolicyResponse item =>
      AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
        item,
      ),
    SimpleSchedulePolicyResponse item =>
      AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
        item,
      ),
    SimpleSchedulePolicyV2Response item =>
      AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['schedulePolicyType']) {
    'LogSchedulePolicy' =>
      AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
        LogSchedulePolicyResponse.fromMap(map),
      ),
    'LongTermSchedulePolicy' =>
      AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
        LongTermSchedulePolicyResponse.fromMap(map),
      ),
    'SimpleSchedulePolicy' =>
      AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
        SimpleSchedulePolicyResponse.fromMap(map),
      ),
    'SimpleSchedulePolicyV2' =>
      AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
        SimpleSchedulePolicyV2Response.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion discriminator',
    ),
  };
}

final class const AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
  final LogSchedulePolicyResponse value,
) extends AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LogSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
  final LongTermSchedulePolicyResponse value,
) extends AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LongTermSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
  final SimpleSchedulePolicyResponse value,
) extends AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
  final SimpleSchedulePolicyV2Response value,
) extends AzureIaaSVMProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicyV2',
    ...value.toMap(),
  };
}
