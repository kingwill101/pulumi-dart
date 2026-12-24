// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscaling_settings_algorithm.dart';

/// Settings for WorkerPool autoscaling.
class const AutoscalingSettings({
  /// The algorithm to use for autoscaling.
  final pulumi.Input<AutoscalingSettingsAlgorithm?>? algorithm,

  /// The maximum number of workers to cap scaling at.
  final pulumi.Input<int?>? maxNumWorkers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscalingSettingsAlgorithm,
            String
          >(algorithm, (value) => value.wireValue),
      'maxNumWorkers': ?maxNumWorkers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeEnumOptionalInput(
        map['algorithm'],
        AutoscalingSettingsAlgorithm.fromValue,
      ),
      maxNumWorkers: pulumi.decodeOptionalInput(
        map['maxNumWorkers'],
        pulumi.decodeInt,
      ),
    );
  }
}
