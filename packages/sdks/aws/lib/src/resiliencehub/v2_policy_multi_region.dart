// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2PolicyMultiRegion({
  /// Multi-region disaster recovery approach. Valid values: `ACTIVE_ACTIVE`, `HOT_STANDBY`, `WARM_STANDBY`, `PILOT_LIGHT`, `BACKUP_AND_RESTORE`.
  required final pulumi.Input<String> disasterRecoveryApproach,

  /// Recovery point objective in minutes.
  final pulumi.Input<int?>? rpoInMinutes,

  /// Recovery time objective in minutes.
  final pulumi.Input<int?>? rtoInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disasterRecoveryApproach': disasterRecoveryApproach,
      'rpoInMinutes': ?rpoInMinutes,
      'rtoInMinutes': ?rtoInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disasterRecoveryApproach: pulumi.decodeInput(
        map['disasterRecoveryApproach'],
        pulumi.decodeString,
      ),
      rpoInMinutes: pulumi.decodeOptionalInput(
        map['rpoInMinutes'],
        pulumi.decodeInt,
      ),
      rtoInMinutes: pulumi.decodeOptionalInput(
        map['rtoInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
