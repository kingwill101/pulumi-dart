// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TablePointInTimeRecovery({
  /// Whether to enable point-in-time recovery. It can take 10 minutes to enable for new tables. If the `pointInTimeRecovery` block is not provided, this defaults to `false`.
  required final pulumi.Input<bool> enabled,

  /// Number of preceding days for which continuous backups are taken and maintained. Default is 35.
  final pulumi.Input<int?>? recoveryPeriodInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'recoveryPeriodInDays': ?recoveryPeriodInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      recoveryPeriodInDays: pulumi.decodeOptionalInput(
        map['recoveryPeriodInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
