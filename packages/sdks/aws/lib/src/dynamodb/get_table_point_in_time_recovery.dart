// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTablePointInTimeRecovery({
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<int> recoveryPeriodInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'recoveryPeriodInDays': recoveryPeriodInDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      recoveryPeriodInDays: pulumi.decodeInput(
        map['recoveryPeriodInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
