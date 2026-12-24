import 'package:pulumi/pulumi.dart' as pulumi;

import 'all_features_response.dart';
import 'categorical_data_quality_metric_threshold_response.dart';
import 'feature_importance_settings_response.dart';
import 'feature_subset_response.dart';
import 'fixed_input_data_response.dart';
import 'numerical_data_quality_metric_threshold_response.dart';
import 'rolling_input_data_response.dart';
import 'static_input_data_response.dart';
import 'top_nfeatures_by_attribution_response.dart';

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
  /// Typed view of [features].
  pulumi.Output<DataQualityMonitoringSignalResponseFeaturesUnion?>?
  get featuresValue => switch (features) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<DataQualityMonitoringSignalResponseFeaturesUnion?>(
            input,
            (value) => value == null
                ? null
                : DataQualityMonitoringSignalResponseFeaturesUnion.fromValue(
                    value,
                  ),
          ),
  };

  /// Typed view of [metricThresholds].
  pulumi.Output<List<DataQualityMonitoringSignalResponseMetricThresholdsUnion>>
  get metricThresholdsValue => metricThresholds
      .toOutput()
      .apply<List<DataQualityMonitoringSignalResponseMetricThresholdsUnion>>(
        (items) =>
            pulumi.decodeList<
              DataQualityMonitoringSignalResponseMetricThresholdsUnion
            >(
              items,
              DataQualityMonitoringSignalResponseMetricThresholdsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [productionData].
  pulumi.Output<DataQualityMonitoringSignalResponseProductionDataUnion>
  get productionDataValue => pulumi
      .decodeUnionInput<DataQualityMonitoringSignalResponseProductionDataUnion>(
        productionData,
        DataQualityMonitoringSignalResponseProductionDataUnion.fromValue,
      );

  /// Typed view of [referenceData].
  pulumi.Output<DataQualityMonitoringSignalResponseReferenceDataUnion>
  get referenceDataValue => pulumi
      .decodeUnionInput<DataQualityMonitoringSignalResponseReferenceDataUnion>(
        referenceData,
        DataQualityMonitoringSignalResponseReferenceDataUnion.fromValue,
      );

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

/// Typed variants selected by the 'filterType' wire property.
sealed class DataQualityMonitoringSignalResponseFeaturesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataQualityMonitoringSignalResponseFeaturesUnion item => item,
    AllFeaturesResponse item =>
      DataQualityMonitoringSignalResponseFeaturesUnionAsAllFeaturesResponse(
        item,
      ),
    FeatureSubsetResponse item =>
      DataQualityMonitoringSignalResponseFeaturesUnionAsFeatureSubsetResponse(
        item,
      ),
    TopNFeaturesByAttributionResponse item =>
      DataQualityMonitoringSignalResponseFeaturesUnionAsTopNFeaturesByAttributionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataQualityMonitoringSignalResponseFeaturesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataQualityMonitoringSignalResponseFeaturesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['filterType']) {
    'AllFeatures' =>
      DataQualityMonitoringSignalResponseFeaturesUnionAsAllFeaturesResponse(
        AllFeaturesResponse.fromMap(map),
      ),
    'FeatureSubset' =>
      DataQualityMonitoringSignalResponseFeaturesUnionAsFeatureSubsetResponse(
        FeatureSubsetResponse.fromMap(map),
      ),
    'TopNByAttribution' =>
      DataQualityMonitoringSignalResponseFeaturesUnionAsTopNFeaturesByAttributionResponse(
        TopNFeaturesByAttributionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataQualityMonitoringSignalResponseFeaturesUnion discriminator',
    ),
  };
}

final class const DataQualityMonitoringSignalResponseFeaturesUnionAsAllFeaturesResponse(
  final AllFeaturesResponse value,
) extends DataQualityMonitoringSignalResponseFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'AllFeatures',
    ...value.toMap(),
  };
}

final class const DataQualityMonitoringSignalResponseFeaturesUnionAsFeatureSubsetResponse(
  final FeatureSubsetResponse value,
) extends DataQualityMonitoringSignalResponseFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'FeatureSubset',
    ...value.toMap(),
  };
}

final class const DataQualityMonitoringSignalResponseFeaturesUnionAsTopNFeaturesByAttributionResponse(
  final TopNFeaturesByAttributionResponse value,
) extends DataQualityMonitoringSignalResponseFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'TopNByAttribution',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'dataType' wire property.
sealed class DataQualityMonitoringSignalResponseMetricThresholdsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataQualityMonitoringSignalResponseMetricThresholdsUnion item => item,
    CategoricalDataQualityMetricThresholdResponse item =>
      DataQualityMonitoringSignalResponseMetricThresholdsUnionAsCategoricalDataQualityMetricThresholdResponse(
        item,
      ),
    NumericalDataQualityMetricThresholdResponse item =>
      DataQualityMonitoringSignalResponseMetricThresholdsUnionAsNumericalDataQualityMetricThresholdResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataQualityMonitoringSignalResponseMetricThresholdsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataQualityMonitoringSignalResponseMetricThresholdsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataType']) {
    'Categorical' =>
      DataQualityMonitoringSignalResponseMetricThresholdsUnionAsCategoricalDataQualityMetricThresholdResponse(
        CategoricalDataQualityMetricThresholdResponse.fromMap(map),
      ),
    'Numerical' =>
      DataQualityMonitoringSignalResponseMetricThresholdsUnionAsNumericalDataQualityMetricThresholdResponse(
        NumericalDataQualityMetricThresholdResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataQualityMonitoringSignalResponseMetricThresholdsUnion discriminator',
    ),
  };
}

final class const DataQualityMonitoringSignalResponseMetricThresholdsUnionAsCategoricalDataQualityMetricThresholdResponse(
  final CategoricalDataQualityMetricThresholdResponse value,
) extends DataQualityMonitoringSignalResponseMetricThresholdsUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'Categorical', ...value.toMap()};
}

final class const DataQualityMonitoringSignalResponseMetricThresholdsUnionAsNumericalDataQualityMetricThresholdResponse(
  final NumericalDataQualityMetricThresholdResponse value,
) extends DataQualityMonitoringSignalResponseMetricThresholdsUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'Numerical', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class DataQualityMonitoringSignalResponseProductionDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataQualityMonitoringSignalResponseProductionDataUnion item => item,
    FixedInputDataResponse item =>
      DataQualityMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
        item,
      ),
    RollingInputDataResponse item =>
      DataQualityMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
        item,
      ),
    StaticInputDataResponse item =>
      DataQualityMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataQualityMonitoringSignalResponseProductionDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataQualityMonitoringSignalResponseProductionDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      DataQualityMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
        FixedInputDataResponse.fromMap(map),
      ),
    'Rolling' =>
      DataQualityMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
        RollingInputDataResponse.fromMap(map),
      ),
    'Static' =>
      DataQualityMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
        StaticInputDataResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataQualityMonitoringSignalResponseProductionDataUnion discriminator',
    ),
  };
}

final class const DataQualityMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
  final FixedInputDataResponse value,
) extends DataQualityMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const DataQualityMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
  final RollingInputDataResponse value,
) extends DataQualityMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const DataQualityMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
  final StaticInputDataResponse value,
) extends DataQualityMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class DataQualityMonitoringSignalResponseReferenceDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataQualityMonitoringSignalResponseReferenceDataUnion item => item,
    FixedInputDataResponse item =>
      DataQualityMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
        item,
      ),
    RollingInputDataResponse item =>
      DataQualityMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
        item,
      ),
    StaticInputDataResponse item =>
      DataQualityMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataQualityMonitoringSignalResponseReferenceDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataQualityMonitoringSignalResponseReferenceDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      DataQualityMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
        FixedInputDataResponse.fromMap(map),
      ),
    'Rolling' =>
      DataQualityMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
        RollingInputDataResponse.fromMap(map),
      ),
    'Static' =>
      DataQualityMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
        StaticInputDataResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataQualityMonitoringSignalResponseReferenceDataUnion discriminator',
    ),
  };
}

final class const DataQualityMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
  final FixedInputDataResponse value,
) extends DataQualityMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const DataQualityMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
  final RollingInputDataResponse value,
) extends DataQualityMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const DataQualityMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
  final StaticInputDataResponse value,
) extends DataQualityMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}
