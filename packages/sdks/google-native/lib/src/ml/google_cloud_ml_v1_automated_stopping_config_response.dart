// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_automated_stopping_config_decay_curve_automated_stopping_config_response.dart';
import 'google_cloud_ml_v1_automated_stopping_config_median_automated_stopping_config_response.dart';

/// Configuration for Automated Early Stopping of Trials. If no implementation_config is set, automated early stopping will not be run.
class const GoogleCloudMlV1AutomatedStoppingConfigResponse({
  required final pulumi.Input<
    GoogleCloudMlV1AutomatedStoppingConfigDecayCurveAutomatedStoppingConfigResponse
  >
  decayCurveStoppingConfig,
  required final pulumi.Input<
    GoogleCloudMlV1AutomatedStoppingConfigMedianAutomatedStoppingConfigResponse
  >
  medianAutomatedStoppingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'decayCurveStoppingConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1AutomatedStoppingConfigDecayCurveAutomatedStoppingConfigResponse,
            Map<String, dynamic>
          >(decayCurveStoppingConfig, (value) => value.toMap()),
      'medianAutomatedStoppingConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1AutomatedStoppingConfigMedianAutomatedStoppingConfigResponse,
            Map<String, dynamic>
          >(medianAutomatedStoppingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      decayCurveStoppingConfig: pulumi.decodeObjectInput(
        map['decayCurveStoppingConfig'],
        GoogleCloudMlV1AutomatedStoppingConfigDecayCurveAutomatedStoppingConfigResponse
            .fromMap,
      ),
      medianAutomatedStoppingConfig: pulumi.decodeObjectInput(
        map['medianAutomatedStoppingConfig'],
        GoogleCloudMlV1AutomatedStoppingConfigMedianAutomatedStoppingConfigResponse
            .fromMap,
      ),
    );
  }
}
