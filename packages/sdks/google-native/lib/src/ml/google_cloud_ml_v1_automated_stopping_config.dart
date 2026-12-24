// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_automated_stopping_config_decay_curve_automated_stopping_config.dart';
import 'google_cloud_ml_v1_automated_stopping_config_median_automated_stopping_config.dart';

/// Configuration for Automated Early Stopping of Trials. If no implementation_config is set, automated early stopping will not be run.
class const GoogleCloudMlV1AutomatedStoppingConfig({
  final pulumi.Input<
    GoogleCloudMlV1AutomatedStoppingConfigDecayCurveAutomatedStoppingConfig?
  >?
  decayCurveStoppingConfig,
  final pulumi.Input<
    GoogleCloudMlV1AutomatedStoppingConfigMedianAutomatedStoppingConfig?
  >?
  medianAutomatedStoppingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'decayCurveStoppingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1AutomatedStoppingConfigDecayCurveAutomatedStoppingConfig,
            Map<String, dynamic>
          >(decayCurveStoppingConfig, (value) => value.toMap()),
      'medianAutomatedStoppingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1AutomatedStoppingConfigMedianAutomatedStoppingConfig,
            Map<String, dynamic>
          >(medianAutomatedStoppingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      decayCurveStoppingConfig: pulumi.decodeOptionalObjectInput(
        map['decayCurveStoppingConfig'],
        GoogleCloudMlV1AutomatedStoppingConfigDecayCurveAutomatedStoppingConfig
            .fromMap,
      ),
      medianAutomatedStoppingConfig: pulumi.decodeOptionalObjectInput(
        map['medianAutomatedStoppingConfig'],
        GoogleCloudMlV1AutomatedStoppingConfigMedianAutomatedStoppingConfig
            .fromMap,
      ),
    );
  }
}
