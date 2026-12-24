// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyVMTieringPolicyArchivedRestorePoint({
  /// The number of days/weeks/months/years to retain backups in current tier before tiering.
  final pulumi.Input<int?>? duration,

  /// The retention duration type. Possible values are `Days`, `Weeks`, `Months` and `Years`.
  final pulumi.Input<String?>? durationType,

  /// The tiering mode to control automatic tiering of recovery points. Possible values are `TierAfter` and `TierRecommended`.
  required final pulumi.Input<String> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'durationType': ?durationType,
      'mode': mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(map['duration'], pulumi.decodeInt),
      durationType: pulumi.decodeOptionalInput(
        map['durationType'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
    );
  }
}
