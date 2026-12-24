import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_schedule_policy.dart';
import 'long_term_retention_policy.dart';
import 'long_term_schedule_policy.dart';
import 'simple_retention_policy.dart';
import 'simple_schedule_policy.dart';
import 'simple_schedule_policy_v2.dart';

/// Mab container-specific backup policy.
class const MabProtectionPolicy({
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
  pulumi.Output<MabProtectionPolicyRetentionPolicyUnion?>?
  get retentionPolicyValue => switch (retentionPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<MabProtectionPolicyRetentionPolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : MabProtectionPolicyRetentionPolicyUnion.fromValue(value),
      ),
  };

  /// Typed view of [schedulePolicy].
  pulumi.Output<MabProtectionPolicySchedulePolicyUnion?>?
  get schedulePolicyValue => switch (schedulePolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<MabProtectionPolicySchedulePolicyUnion?>(
        input,
        (value) => value == null
            ? null
            : MabProtectionPolicySchedulePolicyUnion.fromValue(value),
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
sealed class MabProtectionPolicyRetentionPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MabProtectionPolicyRetentionPolicyUnion item => item,
    LongTermRetentionPolicy item =>
      MabProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(item),
    SimpleRetentionPolicy item =>
      MabProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(item),
    Map map => pulumi.decodeObject(
      map,
      MabProtectionPolicyRetentionPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MabProtectionPolicyRetentionPolicyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['retentionPolicyType']) {
        'LongTermRetentionPolicy' =>
          MabProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
            LongTermRetentionPolicy.fromMap(map),
          ),
        'SimpleRetentionPolicy' =>
          MabProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
            SimpleRetentionPolicy.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown MabProtectionPolicyRetentionPolicyUnion discriminator',
        ),
      };
}

final class const MabProtectionPolicyRetentionPolicyUnionAsLongTermRetentionPolicy(
  final LongTermRetentionPolicy value,
) extends MabProtectionPolicyRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'LongTermRetentionPolicy',
    ...value.toMap(),
  };
}

final class const MabProtectionPolicyRetentionPolicyUnionAsSimpleRetentionPolicy(
  final SimpleRetentionPolicy value,
) extends MabProtectionPolicyRetentionPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'retentionPolicyType': 'SimpleRetentionPolicy',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'schedulePolicyType' wire property.
sealed class MabProtectionPolicySchedulePolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MabProtectionPolicySchedulePolicyUnion item => item,
    LogSchedulePolicy item =>
      MabProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(item),
    LongTermSchedulePolicy item =>
      MabProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(item),
    SimpleSchedulePolicy item =>
      MabProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(item),
    SimpleSchedulePolicyV2 item =>
      MabProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(item),
    Map map => pulumi.decodeObject(
      map,
      MabProtectionPolicySchedulePolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MabProtectionPolicySchedulePolicyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) =>
      switch (map['schedulePolicyType']) {
        'LogSchedulePolicy' =>
          MabProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(
            LogSchedulePolicy.fromMap(map),
          ),
        'LongTermSchedulePolicy' =>
          MabProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(
            LongTermSchedulePolicy.fromMap(map),
          ),
        'SimpleSchedulePolicy' =>
          MabProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(
            SimpleSchedulePolicy.fromMap(map),
          ),
        'SimpleSchedulePolicyV2' =>
          MabProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(
            SimpleSchedulePolicyV2.fromMap(map),
          ),
        _ => throw FormatException(
          'Unknown MabProtectionPolicySchedulePolicyUnion discriminator',
        ),
      };
}

final class const MabProtectionPolicySchedulePolicyUnionAsLogSchedulePolicy(
  final LogSchedulePolicy value,
) extends MabProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LogSchedulePolicy',
    ...value.toMap(),
  };
}

final class const MabProtectionPolicySchedulePolicyUnionAsLongTermSchedulePolicy(
  final LongTermSchedulePolicy value,
) extends MabProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'LongTermSchedulePolicy',
    ...value.toMap(),
  };
}

final class const MabProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicy(
  final SimpleSchedulePolicy value,
) extends MabProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicy',
    ...value.toMap(),
  };
}

final class const MabProtectionPolicySchedulePolicyUnionAsSimpleSchedulePolicyV2(
  final SimpleSchedulePolicyV2 value,
) extends MabProtectionPolicySchedulePolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'schedulePolicyType': 'SimpleSchedulePolicyV2',
    ...value.toMap(),
  };
}
