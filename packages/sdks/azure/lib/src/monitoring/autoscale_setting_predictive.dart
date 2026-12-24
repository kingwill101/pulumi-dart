// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoscaleSettingPredictive({
  /// Specifies the amount of time by which instances are launched in advance. It must be between `PT1M` and `PT1H` in ISO 8601 format.
  final pulumi.Input<String?>? lookAheadTime,

  /// Specifies the predictive scale mode. Possible values are `Enabled` or `ForecastOnly`.
  required final pulumi.Input<String> scaleMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lookAheadTime': ?lookAheadTime,
      'scaleMode': scaleMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lookAheadTime: pulumi.decodeOptionalInput(
        map['lookAheadTime'],
        pulumi.decodeString,
      ),
      scaleMode: pulumi.decodeInput(map['scaleMode'], pulumi.decodeString),
    );
  }
}
