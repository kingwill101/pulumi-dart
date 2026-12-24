// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_metric_threshold_response.dart';

class const CustomMonitoringSignalResponse({
  /// [Required] Reference to the component asset used to calculate the custom metrics.
  required final pulumi.Input<String> componentId,

  /// Monitoring assets to take as input. Key is the component input port name, value is the data asset.
  final pulumi.Input<Map<String, dynamic>?>? inputAssets,

  /// Extra component parameters to take as input. Key is the component literal input port name, value is the parameter value.
  final pulumi.Input<Map<String, dynamic>?>? inputs,

  /// [Required] A list of metrics to calculate and their associated thresholds.
  required final pulumi.Input<List<CustomMetricThresholdResponse>>
  metricThresholds,

  /// The current notification mode for this signal.
  final pulumi.Input<List<String>?>? notificationTypes,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Expected value is 'Custom'.
  required final pulumi.Input<String> signalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId': componentId,
      'inputAssets': ?inputAssets,
      'inputs': ?inputs,
      'metricThresholds':
          pulumi.Input.mapInputValue<
            List<CustomMetricThresholdResponse>,
            List<Map<String, dynamic>>
          >(
            metricThresholds,
            (value) =>
                pulumi.Input.encodeList<
                  CustomMetricThresholdResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notificationTypes': ?notificationTypes,
      'properties': ?properties,
      'signalType': signalType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentId: pulumi.decodeInput(map['componentId'], pulumi.decodeString),
      inputAssets: pulumi.decodeOptionalInput(
        map['inputAssets'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      metricThresholds: pulumi.decodeInput(
        map['metricThresholds'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomMetricThresholdResponse.fromMap,
        ),
      ),
      notificationTypes: pulumi.decodeOptionalInput(
        map['notificationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      signalType: pulumi.decodeInput(map['signalType'], pulumi.decodeString),
    );
  }
}
