// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anomaly_detector_configuration_random_cut_forest_ignore_near_expected_from_above.dart';
import 'anomaly_detector_configuration_random_cut_forest_ignore_near_expected_from_below.dart';

class const AnomalyDetectorConfigurationRandomCutForest({
  /// Configuration block for suppressing anomalies when the observed value is slightly above the expected value. See `ignoreNearExpectedFromAbove` below.
  final pulumi.Input<
    AnomalyDetectorConfigurationRandomCutForestIgnoreNearExpectedFromAbove?
  >?
  ignoreNearExpectedFromAbove,

  /// Configuration block for suppressing anomalies when the observed value is slightly below the expected value. See `ignoreNearExpectedFromBelow` below.
  final pulumi.Input<
    AnomalyDetectorConfigurationRandomCutForestIgnoreNearExpectedFromBelow?
  >?
  ignoreNearExpectedFromBelow,

  /// PromQL query used to select the time series for anomaly detection.
  required final pulumi.Input<String> query,

  /// Number of data points used to train the model. Must be at least `256`.
  final pulumi.Input<int?>? sampleSize,

  /// Number of consecutive data points that form a single input to the model. Must be at least `2`.
  final pulumi.Input<int?>? shingleSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreNearExpectedFromAbove':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalyDetectorConfigurationRandomCutForestIgnoreNearExpectedFromAbove,
            Map<String, dynamic>
          >(ignoreNearExpectedFromAbove, (value) => value.toMap()),
      'ignoreNearExpectedFromBelow':
          ?pulumi.Input.mapOptionalInputValue<
            AnomalyDetectorConfigurationRandomCutForestIgnoreNearExpectedFromBelow,
            Map<String, dynamic>
          >(ignoreNearExpectedFromBelow, (value) => value.toMap()),
      'query': query,
      'sampleSize': ?sampleSize,
      'shingleSize': ?shingleSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreNearExpectedFromAbove: pulumi.decodeOptionalObjectInput(
        map['ignoreNearExpectedFromAbove'],
        AnomalyDetectorConfigurationRandomCutForestIgnoreNearExpectedFromAbove
            .fromMap,
      ),
      ignoreNearExpectedFromBelow: pulumi.decodeOptionalObjectInput(
        map['ignoreNearExpectedFromBelow'],
        AnomalyDetectorConfigurationRandomCutForestIgnoreNearExpectedFromBelow
            .fromMap,
      ),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      sampleSize: pulumi.decodeOptionalInput(
        map['sampleSize'],
        pulumi.decodeInt,
      ),
      shingleSize: pulumi.decodeOptionalInput(
        map['shingleSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
