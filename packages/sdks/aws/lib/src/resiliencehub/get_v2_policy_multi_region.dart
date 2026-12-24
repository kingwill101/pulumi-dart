// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetV2PolicyMultiRegion({
  /// Disaster recovery approach.
  required final pulumi.Input<String> disasterRecoveryApproach,

  /// Recovery point objective in minutes.
  required final pulumi.Input<int> rpoInMinutes,

  /// Recovery time objective in minutes.
  required final pulumi.Input<int> rtoInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disasterRecoveryApproach': disasterRecoveryApproach,
      'rpoInMinutes': rpoInMinutes,
      'rtoInMinutes': rtoInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disasterRecoveryApproach: pulumi.decodeInput(
        map['disasterRecoveryApproach'],
        pulumi.decodeString,
      ),
      rpoInMinutes: pulumi.decodeInput(map['rpoInMinutes'], pulumi.decodeInt),
      rtoInMinutes: pulumi.decodeInput(map['rtoInMinutes'], pulumi.decodeInt),
    );
  }
}
