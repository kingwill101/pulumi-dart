// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters for enabling predictive autoscale.
class const PredictiveAutoscalePolicyResponse({
  /// the amount of time to specify by which instances are launched in advance. It must be between 1 minute and 60 minutes in ISO 8601 format.
  final pulumi.Input<String?>? scaleLookAheadTime,

  /// the predictive autoscale mode
  required final pulumi.Input<String> scaleMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scaleLookAheadTime': ?scaleLookAheadTime,
      'scaleMode': scaleMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scaleLookAheadTime: pulumi.decodeOptionalInput(
        map['scaleLookAheadTime'],
        pulumi.decodeString,
      ),
      scaleMode: pulumi.decodeInput(map['scaleMode'], pulumi.decodeString),
    );
  }
}
