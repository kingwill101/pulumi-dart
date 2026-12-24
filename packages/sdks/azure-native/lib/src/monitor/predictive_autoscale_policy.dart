// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'predictive_autoscale_policy_scale_mode.dart';

/// The parameters for enabling predictive autoscale.
class const PredictiveAutoscalePolicy({
  /// the amount of time to specify by which instances are launched in advance. It must be between 1 minute and 60 minutes in ISO 8601 format.
  final pulumi.Input<String?>? scaleLookAheadTime,

  /// the predictive autoscale mode
  required final pulumi.Input<PredictiveAutoscalePolicyScaleMode> scaleMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scaleLookAheadTime': ?scaleLookAheadTime,
      'scaleMode':
          pulumi.Input.mapInputValue<
            PredictiveAutoscalePolicyScaleMode,
            String
          >(scaleMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scaleLookAheadTime: pulumi.decodeOptionalInput(
        map['scaleLookAheadTime'],
        pulumi.decodeString,
      ),
      scaleMode: pulumi.decodeEnumInput(
        map['scaleMode'],
        PredictiveAutoscalePolicyScaleMode.fromValue,
      ),
    );
  }
}
