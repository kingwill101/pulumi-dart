import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_schedule_policy_response.dart';
import 'long_term_retention_policy_response.dart';
import 'long_term_schedule_policy_response.dart';
import 'simple_retention_policy_response.dart';
import 'simple_schedule_policy_response.dart';
import 'simple_schedule_policy_v2_response.dart';
import 'vault_retention_policy_response.dart';

/// AzureStorage backup policy.
class const AzureFileShareProtectionPolicyResponse({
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
  final pulumi.Input<VaultRetentionPolicyResponse?>? vaultRetentionPolicy,

  /// Type of workload for the backup management
  final pulumi.Input<String?>? workLoadType,
}) {
  /// Typed view of [retentionPolicy].
  pulumi.Output<AzureFileShareProtectionPolicyResponseRetentionPolicyUnion?>?
  get retentionPolicyValue => switch (retentionPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzureFileShareProtectionPolicyResponseRetentionPolicyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzureFileShareProtectionPolicyResponseRetentionPolicyUnion.fromValue(
                value,
              ),
      ),
  };

  /// Typed view of [schedulePolicy].
  pulumi.Output<AzureFileShareProtectionPolicyResponseSchedulePolicyUnion?>?
  get schedulePolicyValue => switch (schedulePolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AzureFileShareProtectionPolicyResponseSchedulePolicyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AzureFileShareProtectionPolicyResponseSchedulePolicyUnion.fromValue(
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
            VaultRetentionPolicyResponse,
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
        VaultRetentionPolicyResponse.fromMap,
      ),
      workLoadType: pulumi.decodeOptionalInput(
        map['workLoadType'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'retentionPolicyType' wire property.
sealed class AzureFileShareProtectionPolicyResponseRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureFileShareProtectionPolicyResponseRetentionPolicyUnion item => item,
    LongTermRetentionPolicyResponse item =>
      AzureFileShareProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        item,
      ),
    SimpleRetentionPolicyResponse item =>
      AzureFileShareProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureFileShareProtectionPolicyResponseRetentionPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureFileShareProtectionPolicyResponseRetentionPolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['retentionPolicyType']) {
    'LongTermRetentionPolicy' =>
      AzureFileShareProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        LongTermRetentionPolicyResponse.fromMap(map),
      ),
    'SimpleRetentionPolicy' =>
      AzureFileShareProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        SimpleRetentionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureFileShareProtectionPolicyResponseRetentionPolicyUnion discriminator',
    ),
  };
}

final class const AzureFileShareProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
  final LongTermRetentionPolicyResponse value,
) extends AzureFileShareProtectionPolicyResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const AzureFileShareProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
  final SimpleRetentionPolicyResponse value,
) extends AzureFileShareProtectionPolicyResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'schedulePolicyType' wire property.
sealed class AzureFileShareProtectionPolicyResponseSchedulePolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureFileShareProtectionPolicyResponseSchedulePolicyUnion item => item,
    LogSchedulePolicyResponse item =>
      AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
        item,
      ),
    LongTermSchedulePolicyResponse item =>
      AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
        item,
      ),
    SimpleSchedulePolicyResponse item =>
      AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
        item,
      ),
    SimpleSchedulePolicyV2Response item =>
      AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureFileShareProtectionPolicyResponseSchedulePolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureFileShareProtectionPolicyResponseSchedulePolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['schedulePolicyType']) {
    'LogSchedulePolicy' =>
      AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
        LogSchedulePolicyResponse.fromMap(map),
      ),
    'LongTermSchedulePolicy' =>
      AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
        LongTermSchedulePolicyResponse.fromMap(map),
      ),
    'SimpleSchedulePolicy' =>
      AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
        SimpleSchedulePolicyResponse.fromMap(map),
      ),
    'SimpleSchedulePolicyV2' =>
      AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
        SimpleSchedulePolicyV2Response.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureFileShareProtectionPolicyResponseSchedulePolicyUnion discriminator',
    ),
  };
}

final class const AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
  final LogSchedulePolicyResponse value,
) extends AzureFileShareProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LogSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
  final LongTermSchedulePolicyResponse value,
) extends AzureFileShareProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LongTermSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
  final SimpleSchedulePolicyResponse value,
) extends AzureFileShareProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicy',
    ...value.toMap(),
  };
}

final class const AzureFileShareProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
  final SimpleSchedulePolicyV2Response value,
) extends AzureFileShareProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicyV2',
    ...value.toMap(),
  };
}
