import 'package:pulumi/pulumi.dart' as pulumi;

import 'all_features.dart';
import 'categorical_data_drift_metric_threshold.dart';
import 'feature_importance_settings.dart';
import 'feature_subset.dart';
import 'fixed_input_data.dart';
import 'numerical_data_drift_metric_threshold.dart';
import 'rolling_input_data.dart';
import 'static_input_data.dart';
import 'top_nfeatures_by_attribution.dart';

class const DataDriftMonitoringSignal({
  /// A dictionary that maps feature names to their respective data types.
  final pulumi.Input<Map<String, dynamic>?>? featureDataTypeOverride,

  /// The settings for computing feature importance.
  final pulumi.Input<FeatureImportanceSettings?>? featureImportanceSettings,

  /// The feature filter which identifies which feature to calculate drift over.
  final pulumi.Input<dynamic>? features,

  /// [Required] A list of metrics to calculate and their associated thresholds.
  required final pulumi.Input<List<dynamic>> metricThresholds,

  /// The current notification mode for this signal.
  final pulumi.Input<List<dynamic>?>? notificationTypes,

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
  pulumi.Output<DataDriftMonitoringSignalFeaturesUnion?>? get featuresValue =>
      switch (features) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<DataDriftMonitoringSignalFeaturesUnion?>(
            input,
            (value) => value == null
                ? null
                : DataDriftMonitoringSignalFeaturesUnion.fromValue(value),
          ),
      };

  /// Typed view of [metricThresholds].
  pulumi.Output<List<DataDriftMonitoringSignalMetricThresholdsUnion>>
  get metricThresholdsValue => metricThresholds
      .toOutput()
      .apply<List<DataDriftMonitoringSignalMetricThresholdsUnion>>(
        (items) =>
            pulumi.decodeList<DataDriftMonitoringSignalMetricThresholdsUnion>(
              items,
              DataDriftMonitoringSignalMetricThresholdsUnion.fromValue,
            ),
      );

  /// Typed view of [productionData].
  pulumi.Output<DataDriftMonitoringSignalProductionDataUnion>
  get productionDataValue =>
      pulumi.decodeUnionInput<DataDriftMonitoringSignalProductionDataUnion>(
        productionData,
        DataDriftMonitoringSignalProductionDataUnion.fromValue,
      );

  /// Typed view of [referenceData].
  pulumi.Output<DataDriftMonitoringSignalReferenceDataUnion>
  get referenceDataValue =>
      pulumi.decodeUnionInput<DataDriftMonitoringSignalReferenceDataUnion>(
        referenceData,
        DataDriftMonitoringSignalReferenceDataUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureDataTypeOverride': ?featureDataTypeOverride,
      'featureImportanceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureImportanceSettings,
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
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      featureImportanceSettings: pulumi.decodeOptionalObjectInput(
        map['featureImportanceSettings'],
        FeatureImportanceSettings.fromMap,
      ),
      features: pulumi.decodeOptionalInput(map['features'], (value) => value),
      metricThresholds: pulumi.decodeInput(
        map['metricThresholds'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      notificationTypes: pulumi.decodeOptionalInput(
        map['notificationTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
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
sealed class DataDriftMonitoringSignalFeaturesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataDriftMonitoringSignalFeaturesUnion item => item,
    AllFeatures item => DataDriftMonitoringSignalFeaturesUnionAsAllFeatures(
      item,
    ),
    FeatureSubset item => DataDriftMonitoringSignalFeaturesUnionAsFeatureSubset(
      item,
    ),
    TopNFeaturesByAttribution item =>
      DataDriftMonitoringSignalFeaturesUnionAsTopNFeaturesByAttribution(item),
    Map map => pulumi.decodeObject(
      map,
      DataDriftMonitoringSignalFeaturesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataDriftMonitoringSignalFeaturesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['filterType']) {
    'AllFeatures' => DataDriftMonitoringSignalFeaturesUnionAsAllFeatures(
      AllFeatures.fromMap(map),
    ),
    'FeatureSubset' => DataDriftMonitoringSignalFeaturesUnionAsFeatureSubset(
      FeatureSubset.fromMap(map),
    ),
    'TopNByAttribution' =>
      DataDriftMonitoringSignalFeaturesUnionAsTopNFeaturesByAttribution(
        TopNFeaturesByAttribution.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataDriftMonitoringSignalFeaturesUnion discriminator',
    ),
  };
}

final class const DataDriftMonitoringSignalFeaturesUnionAsAllFeatures(
  final AllFeatures value,
) extends DataDriftMonitoringSignalFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'AllFeatures',
    ...value.toMap(),
  };
}

final class const DataDriftMonitoringSignalFeaturesUnionAsFeatureSubset(
  final FeatureSubset value,
) extends DataDriftMonitoringSignalFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'FeatureSubset',
    ...value.toMap(),
  };
}

final class const DataDriftMonitoringSignalFeaturesUnionAsTopNFeaturesByAttribution(
  final TopNFeaturesByAttribution value,
) extends DataDriftMonitoringSignalFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'TopNByAttribution',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'dataType' wire property.
sealed class DataDriftMonitoringSignalMetricThresholdsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataDriftMonitoringSignalMetricThresholdsUnion item => item,
    CategoricalDataDriftMetricThreshold item =>
      DataDriftMonitoringSignalMetricThresholdsUnionAsCategoricalDataDriftMetricThreshold(
        item,
      ),
    NumericalDataDriftMetricThreshold item =>
      DataDriftMonitoringSignalMetricThresholdsUnionAsNumericalDataDriftMetricThreshold(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataDriftMonitoringSignalMetricThresholdsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataDriftMonitoringSignalMetricThresholdsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataType']) {
    'Categorical' =>
      DataDriftMonitoringSignalMetricThresholdsUnionAsCategoricalDataDriftMetricThreshold(
        CategoricalDataDriftMetricThreshold.fromMap(map),
      ),
    'Numerical' =>
      DataDriftMonitoringSignalMetricThresholdsUnionAsNumericalDataDriftMetricThreshold(
        NumericalDataDriftMetricThreshold.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataDriftMonitoringSignalMetricThresholdsUnion discriminator',
    ),
  };
}

final class const DataDriftMonitoringSignalMetricThresholdsUnionAsCategoricalDataDriftMetricThreshold(
  final CategoricalDataDriftMetricThreshold value,
) extends DataDriftMonitoringSignalMetricThresholdsUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'Categorical', ...value.toMap()};
}

final class const DataDriftMonitoringSignalMetricThresholdsUnionAsNumericalDataDriftMetricThreshold(
  final NumericalDataDriftMetricThreshold value,
) extends DataDriftMonitoringSignalMetricThresholdsUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'Numerical', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class DataDriftMonitoringSignalProductionDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataDriftMonitoringSignalProductionDataUnion item => item,
    FixedInputData item =>
      DataDriftMonitoringSignalProductionDataUnionAsFixedInputData(item),
    RollingInputData item =>
      DataDriftMonitoringSignalProductionDataUnionAsRollingInputData(item),
    StaticInputData item =>
      DataDriftMonitoringSignalProductionDataUnionAsStaticInputData(item),
    Map map => pulumi.decodeObject(
      map,
      DataDriftMonitoringSignalProductionDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataDriftMonitoringSignalProductionDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' => DataDriftMonitoringSignalProductionDataUnionAsFixedInputData(
      FixedInputData.fromMap(map),
    ),
    'Rolling' => DataDriftMonitoringSignalProductionDataUnionAsRollingInputData(
      RollingInputData.fromMap(map),
    ),
    'Static' => DataDriftMonitoringSignalProductionDataUnionAsStaticInputData(
      StaticInputData.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DataDriftMonitoringSignalProductionDataUnion discriminator',
    ),
  };
}

final class const DataDriftMonitoringSignalProductionDataUnionAsFixedInputData(
  final FixedInputData value,
) extends DataDriftMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const DataDriftMonitoringSignalProductionDataUnionAsRollingInputData(
  final RollingInputData value,
) extends DataDriftMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const DataDriftMonitoringSignalProductionDataUnionAsStaticInputData(
  final StaticInputData value,
) extends DataDriftMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class DataDriftMonitoringSignalReferenceDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataDriftMonitoringSignalReferenceDataUnion item => item,
    FixedInputData item =>
      DataDriftMonitoringSignalReferenceDataUnionAsFixedInputData(item),
    RollingInputData item =>
      DataDriftMonitoringSignalReferenceDataUnionAsRollingInputData(item),
    StaticInputData item =>
      DataDriftMonitoringSignalReferenceDataUnionAsStaticInputData(item),
    Map map => pulumi.decodeObject(
      map,
      DataDriftMonitoringSignalReferenceDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataDriftMonitoringSignalReferenceDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' => DataDriftMonitoringSignalReferenceDataUnionAsFixedInputData(
      FixedInputData.fromMap(map),
    ),
    'Rolling' => DataDriftMonitoringSignalReferenceDataUnionAsRollingInputData(
      RollingInputData.fromMap(map),
    ),
    'Static' => DataDriftMonitoringSignalReferenceDataUnionAsStaticInputData(
      StaticInputData.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DataDriftMonitoringSignalReferenceDataUnion discriminator',
    ),
  };
}

final class const DataDriftMonitoringSignalReferenceDataUnionAsFixedInputData(
  final FixedInputData value,
) extends DataDriftMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const DataDriftMonitoringSignalReferenceDataUnionAsRollingInputData(
  final RollingInputData value,
) extends DataDriftMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const DataDriftMonitoringSignalReferenceDataUnionAsStaticInputData(
  final StaticInputData value,
) extends DataDriftMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}
