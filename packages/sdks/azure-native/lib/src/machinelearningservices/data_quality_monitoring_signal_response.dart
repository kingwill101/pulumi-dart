// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_importance_settings_response.dart';

class const DataQualityMonitoringSignalResponse({
  /// A dictionary that maps feature names to their respective data types.
  final pulumi.Input<Map<String, String>?>? featureDataTypeOverride,

  /// The settings for computing feature importance.
  final pulumi.Input<FeatureImportanceSettingsResponse?>?
  featureImportanceSettings,

  /// The features to calculate drift over.
  final pulumi.Input<dynamic>? features,

  /// [Required] A list of metrics to calculate and their associated thresholds.
  required final pulumi.Input<List<dynamic>> metricThresholds,

  /// The current notification mode for this signal.
  final pulumi.Input<List<String>?>? notificationTypes,

  /// [Required] The data produced by the production service which drift will be calculated for.
  required final pulumi.Input<dynamic> productionData,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<Map<String, String>?>? properties,

  /// [Required] The data to calculate drift against.
  required final pulumi.Input<dynamic> referenceData,

  /// Expected value is 'DataQuality'.
  required final pulumi.Input<String> signalType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureDataTypeOverride': ?featureDataTypeOverride,
      'featureImportanceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureImportanceSettingsResponse,
            Map<String, dynamic>
          >(featureImportanceSettings, (value) => value.toMap()),
      'features': ?features,
      'metricThresholds': metricThresholds,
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
      featureImportanceSettings: pulumi.decodeOptionalObjectInput(
        map['featureImportanceSettings'],
        FeatureImportanceSettingsResponse.fromMap,
      ),
      features: pulumi.decodeOptionalInput(map['features'], (value) => value),
      metricThresholds: pulumi.decodeInput(
        map['metricThresholds'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      notificationTypes: pulumi.decodeOptionalInput(
        map['notificationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      productionData: pulumi.decodeInput(
        map['productionData'],
        (value) => value,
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
