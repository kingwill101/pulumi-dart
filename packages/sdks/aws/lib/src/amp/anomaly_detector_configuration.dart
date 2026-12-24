// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anomaly_detector_configuration_random_cut_forest.dart';

class const AnomalyDetectorConfiguration({
  /// Configuration block for the Random Cut Forest anomaly detection algorithm. See `randomCutForest` below.
  required final pulumi.Input<AnomalyDetectorConfigurationRandomCutForest>
  randomCutForest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'randomCutForest':
          pulumi.Input.mapInputValue<
            AnomalyDetectorConfigurationRandomCutForest,
            Map<String, dynamic>
          >(randomCutForest, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      randomCutForest: pulumi.decodeObjectInput(
        map['randomCutForest'],
        AnomalyDetectorConfigurationRandomCutForest.fromMap,
      ),
    );
  }
}
