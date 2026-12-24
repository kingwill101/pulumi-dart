// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_attribution_metric_threshold_response.dart';
import 'feature_importance_settings_response.dart';

class const FeatureAttributionDriftMonitoringSignalResponse({
  /// A dictionary that maps feature names to their respective data types.
  final pulumi.Input<Map<String, String>?>? featureDataTypeOverride,

  /// [Required] The settings for computing feature importance.
  required final pulumi.Input<FeatureImportanceSettingsResponse>
  featureImportanceSettings,

  /// [Required] A list of metrics to calculate and their associated thresholds.
  required final pulumi.Input<FeatureAttributionMetricThresholdResponse>
  metricThreshold,

  /// The current notification mode for this signal.
  final pulumi.Input<List<String>?>? notificationTypes,

  /// [Required] The data which drift will be calculated for.
  required final pulumi.Input<List<dynamic>> productionData,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<Map<String, String>?>? properties,

  /// [Required] The data to calculate drift against.
  required final pulumi.Input<dynamic> referenceData,

  /// Expected value is 'FeatureAttributionDrift'.
  required final pulumi.Input<String> signalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureDataTypeOverride': ?featureDataTypeOverride,
      'featureImportanceSettings':
          pulumi.Input.mapInputValue<
            FeatureImportanceSettingsResponse,
            Map<String, dynamic>
          >(featureImportanceSettings, (value) => value.toMap()),
      'metricThreshold':
          pulumi.Input.mapInputValue<
            FeatureAttributionMetricThresholdResponse,
            Map<String, dynamic>
          >(metricThreshold, (value) => value.toMap()),
      'notificationTypes': ?notificationTypes,
      'productionData': productionData,
      'properties': ?properties,
      'referenceData': referenceData,
      'signalType': signalType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureDataTypeOverride: pulumi.decodeOptionalInput(
        map['featureDataTypeOverride'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      featureImportanceSettings: pulumi.decodeObjectInput(
        map['featureImportanceSettings'],
        FeatureImportanceSettingsResponse.fromMap,
      ),
      metricThreshold: pulumi.decodeObjectInput(
        map['metricThreshold'],
        FeatureAttributionMetricThresholdResponse.fromMap,
      ),
      notificationTypes: pulumi.decodeOptionalInput(
        map['notificationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      productionData: pulumi.decodeInput(
        map['productionData'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      referenceData: pulumi.decodeInput(map['referenceData'], (value) => value),
      signalType: pulumi.decodeInput(map['signalType'], pulumi.decodeString),
    );
  }
}
