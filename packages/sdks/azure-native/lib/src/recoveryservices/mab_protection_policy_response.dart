import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_schedule_policy_response.dart';
import 'long_term_retention_policy_response.dart';
import 'long_term_schedule_policy_response.dart';
import 'simple_retention_policy_response.dart';
import 'simple_schedule_policy_response.dart';
import 'simple_schedule_policy_v2_response.dart';

/// Mab container-specific backup policy.
class const MabProtectionPolicyResponse({
  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'MAB'.
  required final pulumi.Input<String> backupManagementType,

  /// Number of items associated with this policy.
  final pulumi.Input<int?>? protectedItemsCount,

  /// ResourceGuard Operation Requests
  final pulumi.Input<List<String>?>? resourceGuardOperationRequests,

  /// Retention policy details.
  final pulumi.Input<dynamic>? retentionPolicy,

  /// Backup schedule of backup policy.
  final pulumi.Input<dynamic>? schedulePolicy,
}) {
  /// Typed view of [retentionPolicy].
  pulumi.Output<MabProtectionPolicyResponseRetentionPolicyUnion?>?
  get retentionPolicyValue => switch (retentionPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<MabProtectionPolicyResponseRetentionPolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : MabProtectionPolicyResponseRetentionPolicyUnion.fromValue(value),
      ),
  };

  /// Typed view of [schedulePolicy].
  pulumi.Output<MabProtectionPolicyResponseSchedulePolicyUnion?>?
  get schedulePolicyValue => switch (schedulePolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<MabProtectionPolicyResponseSchedulePolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : MabProtectionPolicyResponseSchedulePolicyUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupManagementType': backupManagementType,
      'protectedItemsCount': ?protectedItemsCount,
      'resourceGuardOperationRequests': ?resourceGuardOperationRequests,
      'retentionPolicy': ?retentionPolicy,
      'schedulePolicy': ?schedulePolicy,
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
    );
  }
}

/// Typed variants selected by the 'retentionPolicyType' wire property.
sealed class MabProtectionPolicyResponseRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MabProtectionPolicyResponseRetentionPolicyUnion item => item,
    LongTermRetentionPolicyResponse item =>
      MabProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        item,
      ),
    SimpleRetentionPolicyResponse item =>
      MabProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MabProtectionPolicyResponseRetentionPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MabProtectionPolicyResponseRetentionPolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['retentionPolicyType']) {
    'LongTermRetentionPolicy' =>
      MabProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
        LongTermRetentionPolicyResponse.fromMap(map),
      ),
    'SimpleRetentionPolicy' =>
      MabProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
        SimpleRetentionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MabProtectionPolicyResponseRetentionPolicyUnion discriminator',
    ),
  };
}

final class const MabProtectionPolicyResponseRetentionPolicyUnionAsLongTermRetentionPolicyResponse(
  final LongTermRetentionPolicyResponse value,
) extends MabProtectionPolicyResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const MabProtectionPolicyResponseRetentionPolicyUnionAsSimpleRetentionPolicyResponse(
  final SimpleRetentionPolicyResponse value,
) extends MabProtectionPolicyResponseRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'schedulePolicyType' wire property.
sealed class MabProtectionPolicyResponseSchedulePolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MabProtectionPolicyResponseSchedulePolicyUnion item => item,
    LogSchedulePolicyResponse item =>
      MabProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
        item,
      ),
    LongTermSchedulePolicyResponse item =>
      MabProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
        item,
      ),
    SimpleSchedulePolicyResponse item =>
      MabProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
        item,
      ),
    SimpleSchedulePolicyV2Response item =>
      MabProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MabProtectionPolicyResponseSchedulePolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MabProtectionPolicyResponseSchedulePolicyUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['schedulePolicyType']) {
    'LogSchedulePolicy' =>
      MabProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
        LogSchedulePolicyResponse.fromMap(map),
      ),
    'LongTermSchedulePolicy' =>
      MabProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
        LongTermSchedulePolicyResponse.fromMap(map),
      ),
    'SimpleSchedulePolicy' =>
      MabProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
        SimpleSchedulePolicyResponse.fromMap(map),
      ),
    'SimpleSchedulePolicyV2' =>
      MabProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
        SimpleSchedulePolicyV2Response.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MabProtectionPolicyResponseSchedulePolicyUnion discriminator',
    ),
  };
}

final class const MabProtectionPolicyResponseSchedulePolicyUnionAsLogSchedulePolicyResponse(
  final LogSchedulePolicyResponse value,
) extends MabProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LogSchedulePolicy',
    ...value.toMap(),
  };
}

final class const MabProtectionPolicyResponseSchedulePolicyUnionAsLongTermSchedulePolicyResponse(
  final LongTermSchedulePolicyResponse value,
) extends MabProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LongTermSchedulePolicy',
    ...value.toMap(),
  };
}

final class const MabProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyResponse(
  final SimpleSchedulePolicyResponse value,
) extends MabProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicy',
    ...value.toMap(),
  };
}

final class const MabProtectionPolicyResponseSchedulePolicyUnionAsSimpleSchedulePolicyV2Response(
  final SimpleSchedulePolicyV2Response value,
) extends MabProtectionPolicyResponseSchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicyV2',
    ...value.toMap(),
  };
}
