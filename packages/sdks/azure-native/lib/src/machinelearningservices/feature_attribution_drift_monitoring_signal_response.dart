import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_attribution_metric_threshold_response.dart';
import 'feature_importance_settings_response.dart';
import 'fixed_input_data_response.dart';
import 'rolling_input_data_response.dart';
import 'static_input_data_response.dart';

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
  /// Typed view of [productionData].
  pulumi.Output<
    List<FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion>
  >
  get productionDataValue =>
      productionData.toOutput().apply<
        List<FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion>
      >(
        (items) =>
            pulumi.decodeList<
              FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion
            >(
              items,
              FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion
                  .fromValue,
            ),
      );

  /// Typed view of [referenceData].
  pulumi.Output<
    FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnion
  >
  get referenceDataValue =>
      pulumi.decodeUnionInput<
        FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnion
      >(
        referenceData,
        FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnion
            .fromValue,
      );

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

/// Typed variants selected by the 'inputDataType' wire property.
sealed class FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion item =>
      item,
    FixedInputDataResponse item =>
      FeatureAttributionDriftMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
        item,
      ),
    RollingInputDataResponse item =>
      FeatureAttributionDriftMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
        item,
      ),
    StaticInputDataResponse item =>
      FeatureAttributionDriftMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      FeatureAttributionDriftMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
        FixedInputDataResponse.fromMap(map),
      ),
    'Rolling' =>
      FeatureAttributionDriftMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
        RollingInputDataResponse.fromMap(map),
      ),
    'Static' =>
      FeatureAttributionDriftMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
        StaticInputDataResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion discriminator',
    ),
  };
}

final class const FeatureAttributionDriftMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
  final FixedInputDataResponse value,
) extends FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const FeatureAttributionDriftMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
  final RollingInputDataResponse value,
) extends FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const FeatureAttributionDriftMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
  final StaticInputDataResponse value,
) extends FeatureAttributionDriftMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnion item =>
      item,
    FixedInputDataResponse item =>
      FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
        item,
      ),
    RollingInputDataResponse item =>
      FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
        item,
      ),
    StaticInputDataResponse item =>
      FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
        FixedInputDataResponse.fromMap(map),
      ),
    'Rolling' =>
      FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
        RollingInputDataResponse.fromMap(map),
      ),
    'Static' =>
      FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
        StaticInputDataResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnion discriminator',
    ),
  };
}

final class const FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
  final FixedInputDataResponse value,
) extends FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
  final RollingInputDataResponse value,
) extends FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
  final StaticInputDataResponse value,
) extends FeatureAttributionDriftMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}
