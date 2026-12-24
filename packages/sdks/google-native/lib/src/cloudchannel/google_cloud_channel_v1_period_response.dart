// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents period in days/months/years.
class const GoogleCloudChannelV1PeriodResponse({
  /// Total duration of Period Type defined.
  required final pulumi.Input<int> duration,

  /// Period Type.
  required final pulumi.Input<String> periodType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'duration': duration, 'periodType': periodType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeInt),
      periodType: pulumi.decodeInput(map['periodType'], pulumi.decodeString),
    );
  }
}
