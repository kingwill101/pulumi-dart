// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LifecyclePolicyPolicyDetailsScheduleShareRule({
  /// The IDs of the AWS accounts with which to share the snapshots.
  required final pulumi.Input<List<String>> targetAccounts,

  /// The period after which snapshots that are shared with other AWS accounts are automatically unshared.
  final pulumi.Input<int?>? unshareInterval,

  /// The unit of time for the automatic unsharing interval. Valid values are `DAYS`, `WEEKS`, `MONTHS`, `YEARS`.
  final pulumi.Input<String?>? unshareIntervalUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetAccounts': targetAccounts,
      'unshareInterval': ?unshareInterval,
      'unshareIntervalUnit': ?unshareIntervalUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetAccounts: pulumi.decodeInput(
        map['targetAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      unshareInterval: pulumi.decodeOptionalInput(
        map['unshareInterval'],
        pulumi.decodeInt,
      ),
      unshareIntervalUnit: pulumi.decodeOptionalInput(
        map['unshareIntervalUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
