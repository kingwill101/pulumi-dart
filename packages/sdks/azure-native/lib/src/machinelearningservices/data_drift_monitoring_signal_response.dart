import 'package:pulumi/pulumi.dart' as pulumi;

import 'all_features_response.dart';
import 'categorical_data_drift_metric_threshold_response.dart';
import 'feature_importance_settings_response.dart';
import 'feature_subset_response.dart';
import 'fixed_input_data_response.dart';
import 'numerical_data_drift_metric_threshold_response.dart';
import 'rolling_input_data_response.dart';
import 'static_input_data_response.dart';
import 'top_nfeatures_by_attribution_response.dart';

class const DataDriftMonitoringSignalResponse({
  /// A dictionary that maps feature names to their respective data types.
  final pulumi.Input<Map<String, String>?>? featureDataTypeOverride,

  /// The settings for computing feature importance.
  final pulumi.Input<FeatureImportanceSettingsResponse?>?
  featureImportanceSettings,

  /// The feature filter which identifies which feature to calculate drift over.
  final pulumi.Input<dynamic>? features,

  /// [Required] A list of metrics to calculate and their associated thresholds.
  required final pulumi.Input<List<dynamic>> metricThresholds,

  /// The current notification mode for this signal.
  final pulumi.Input<List<String>?>? notificationTypes,

  /// [Required] The data which drift will be calculated for.
  required final pulumi.Input<dynamic> productionData,

  /// Property dictionary. Properties can be added, but not removed or altered.
  final pulumi.Input<Map<String, String>?>? properties,

  /// [Required] The data to calculate drift against.
  required final pulumi.Input<dynamic> referenceData,

  /// Expected value is 'DataDrift'.
  required final pulumi.Input<String> signalType,
}) {
  /// Typed view of [features].
  pulumi.Output<DataDriftMonitoringSignalResponseFeaturesUnion?>?
  get featuresValue => switch (features) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<DataDriftMonitoringSignalResponseFeaturesUnion?>(
        input,
        (value) => value == null
            ? null
            : DataDriftMonitoringSignalResponseFeaturesUnion.fromValue(value),
      ),
  };

  /// Typed view of [metricThresholds].
  pulumi.Output<List<DataDriftMonitoringSignalResponseMetricThresholdsUnion>>
  get metricThresholdsValue => metricThresholds
      .toOutput()
      .apply<List<DataDriftMonitoringSignalResponseMetricThresholdsUnion>>(
        (items) => pulumi
            .decodeList<DataDriftMonitoringSignalResponseMetricThresholdsUnion>(
              items,
              DataDriftMonitoringSignalResponseMetricThresholdsUnion.fromValue,
            ),
      );

  /// Typed view of [productionData].
  pulumi.Output<DataDriftMonitoringSignalResponseProductionDataUnion>
  get productionDataValue => pulumi
      .decodeUnionInput<DataDriftMonitoringSignalResponseProductionDataUnion>(
        productionData,
        DataDriftMonitoringSignalResponseProductionDataUnion.fromValue,
      );

  /// Typed view of [referenceData].
  pulumi.Output<DataDriftMonitoringSignalResponseReferenceDataUnion>
  get referenceDataValue => pulumi
      .decodeUnionInput<DataDriftMonitoringSignalResponseReferenceDataUnion>(
        referenceData,
        DataDriftMonitoringSignalResponseReferenceDataUnion.fromValue,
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
sealed class DataDriftMonitoringSignalResponseFeaturesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataDriftMonitoringSignalResponseFeaturesUnion item => item,
    AllFeaturesResponse item =>
      DataDriftMonitoringSignalResponseFeaturesUnionAsAllFeaturesResponse(item),
    FeatureSubsetResponse item =>
      DataDriftMonitoringSignalResponseFeaturesUnionAsFeatureSubsetResponse(
        item,
      ),
    TopNFeaturesByAttributionResponse item =>
      DataDriftMonitoringSignalResponseFeaturesUnionAsTopNFeaturesByAttributionResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataDriftMonitoringSignalResponseFeaturesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataDriftMonitoringSignalResponseFeaturesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['filterType']) {
    'AllFeatures' =>
      DataDriftMonitoringSignalResponseFeaturesUnionAsAllFeaturesResponse(
        AllFeaturesResponse.fromMap(map),
      ),
    'FeatureSubset' =>
      DataDriftMonitoringSignalResponseFeaturesUnionAsFeatureSubsetResponse(
        FeatureSubsetResponse.fromMap(map),
      ),
    'TopNByAttribution' =>
      DataDriftMonitoringSignalResponseFeaturesUnionAsTopNFeaturesByAttributionResponse(
        TopNFeaturesByAttributionResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataDriftMonitoringSignalResponseFeaturesUnion discriminator',
    ),
  };
}

final class const DataDriftMonitoringSignalResponseFeaturesUnionAsAllFeaturesResponse(
  final AllFeaturesResponse value,
) extends DataDriftMonitoringSignalResponseFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'AllFeatures',
    ...value.toMap(),
  };
}

final class const DataDriftMonitoringSignalResponseFeaturesUnionAsFeatureSubsetResponse(
  final FeatureSubsetResponse value,
) extends DataDriftMonitoringSignalResponseFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'FeatureSubset',
    ...value.toMap(),
  };
}

final class const DataDriftMonitoringSignalResponseFeaturesUnionAsTopNFeaturesByAttributionResponse(
  final TopNFeaturesByAttributionResponse value,
) extends DataDriftMonitoringSignalResponseFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'TopNByAttribution',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'dataType' wire property.
sealed class DataDriftMonitoringSignalResponseMetricThresholdsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataDriftMonitoringSignalResponseMetricThresholdsUnion item => item,
    CategoricalDataDriftMetricThresholdResponse item =>
      DataDriftMonitoringSignalResponseMetricThresholdsUnionAsCategoricalDataDriftMetricThresholdResponse(
        item,
      ),
    NumericalDataDriftMetricThresholdResponse item =>
      DataDriftMonitoringSignalResponseMetricThresholdsUnionAsNumericalDataDriftMetricThresholdResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataDriftMonitoringSignalResponseMetricThresholdsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataDriftMonitoringSignalResponseMetricThresholdsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataType']) {
    'Categorical' =>
      DataDriftMonitoringSignalResponseMetricThresholdsUnionAsCategoricalDataDriftMetricThresholdResponse(
        CategoricalDataDriftMetricThresholdResponse.fromMap(map),
      ),
    'Numerical' =>
      DataDriftMonitoringSignalResponseMetricThresholdsUnionAsNumericalDataDriftMetricThresholdResponse(
        NumericalDataDriftMetricThresholdResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataDriftMonitoringSignalResponseMetricThresholdsUnion discriminator',
    ),
  };
}

final class const DataDriftMonitoringSignalResponseMetricThresholdsUnionAsCategoricalDataDriftMetricThresholdResponse(
  final CategoricalDataDriftMetricThresholdResponse value,
) extends DataDriftMonitoringSignalResponseMetricThresholdsUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'Categorical', ...value.toMap()};
}

final class const DataDriftMonitoringSignalResponseMetricThresholdsUnionAsNumericalDataDriftMetricThresholdResponse(
  final NumericalDataDriftMetricThresholdResponse value,
) extends DataDriftMonitoringSignalResponseMetricThresholdsUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'Numerical', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class DataDriftMonitoringSignalResponseProductionDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataDriftMonitoringSignalResponseProductionDataUnion item => item,
    FixedInputDataResponse item =>
      DataDriftMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
        item,
      ),
    RollingInputDataResponse item =>
      DataDriftMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
        item,
      ),
    StaticInputDataResponse item =>
      DataDriftMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataDriftMonitoringSignalResponseProductionDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataDriftMonitoringSignalResponseProductionDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      DataDriftMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
        FixedInputDataResponse.fromMap(map),
      ),
    'Rolling' =>
      DataDriftMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
        RollingInputDataResponse.fromMap(map),
      ),
    'Static' =>
      DataDriftMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
        StaticInputDataResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataDriftMonitoringSignalResponseProductionDataUnion discriminator',
    ),
  };
}

final class const DataDriftMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
  final FixedInputDataResponse value,
) extends DataDriftMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const DataDriftMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
  final RollingInputDataResponse value,
) extends DataDriftMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const DataDriftMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
  final StaticInputDataResponse value,
) extends DataDriftMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class DataDriftMonitoringSignalResponseReferenceDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataDriftMonitoringSignalResponseReferenceDataUnion item => item,
    FixedInputDataResponse item =>
      DataDriftMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
        item,
      ),
    RollingInputDataResponse item =>
      DataDriftMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
        item,
      ),
    StaticInputDataResponse item =>
      DataDriftMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataDriftMonitoringSignalResponseReferenceDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataDriftMonitoringSignalResponseReferenceDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      DataDriftMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
        FixedInputDataResponse.fromMap(map),
      ),
    'Rolling' =>
      DataDriftMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
        RollingInputDataResponse.fromMap(map),
      ),
    'Static' =>
      DataDriftMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
        StaticInputDataResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataDriftMonitoringSignalResponseReferenceDataUnion discriminator',
    ),
  };
}

final class const DataDriftMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
  final FixedInputDataResponse value,
) extends DataDriftMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const DataDriftMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
  final RollingInputDataResponse value,
) extends DataDriftMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const DataDriftMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
  final StaticInputDataResponse value,
) extends DataDriftMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}
