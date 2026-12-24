import 'package:pulumi/pulumi.dart' as pulumi;

import 'all_features.dart';
import 'categorical_data_quality_metric_threshold.dart';
import 'feature_importance_settings.dart';
import 'feature_subset.dart';
import 'fixed_input_data.dart';
import 'numerical_data_quality_metric_threshold.dart';
import 'rolling_input_data.dart';
import 'static_input_data.dart';
import 'top_nfeatures_by_attribution.dart';

class const DataQualityMonitoringSignal({
  /// A dictionary that maps feature names to their respective data types.
  final pulumi.Input<Map<String, dynamic>?>? featureDataTypeOverride,

  /// The settings for computing feature importance.
  final pulumi.Input<FeatureImportanceSettings?>? featureImportanceSettings,

  /// The features to calculate drift over.
  final pulumi.Input<dynamic>? features,

  /// [Required] A list of metrics to calculate and their associated thresholds.
  required final pulumi.Input<List<dynamic>> metricThresholds,

  /// The current notification mode for this signal.
  final pulumi.Input<List<dynamic>?>? notificationTypes,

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
  pulumi.Output<DataQualityMonitoringSignalFeaturesUnion?>? get featuresValue =>
      switch (features) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<DataQualityMonitoringSignalFeaturesUnion?>(
            input,
            (value) => value == null
                ? null
                : DataQualityMonitoringSignalFeaturesUnion.fromValue(value),
          ),
      };

  /// Typed view of [metricThresholds].
  pulumi.Output<List<DataQualityMonitoringSignalMetricThresholdsUnion>>
  get metricThresholdsValue => metricThresholds
      .toOutput()
      .apply<List<DataQualityMonitoringSignalMetricThresholdsUnion>>(
        (items) =>
            pulumi.decodeList<DataQualityMonitoringSignalMetricThresholdsUnion>(
              items,
              DataQualityMonitoringSignalMetricThresholdsUnion.fromValue,
            ),
      );

  /// Typed view of [productionData].
  pulumi.Output<DataQualityMonitoringSignalProductionDataUnion>
  get productionDataValue =>
      pulumi.decodeUnionInput<DataQualityMonitoringSignalProductionDataUnion>(
        productionData,
        DataQualityMonitoringSignalProductionDataUnion.fromValue,
      );

  /// Typed view of [referenceData].
  pulumi.Output<DataQualityMonitoringSignalReferenceDataUnion>
  get referenceDataValue =>
      pulumi.decodeUnionInput<DataQualityMonitoringSignalReferenceDataUnion>(
        referenceData,
        DataQualityMonitoringSignalReferenceDataUnion.fromValue,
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
sealed class DataQualityMonitoringSignalFeaturesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataQualityMonitoringSignalFeaturesUnion item => item,
    AllFeatures item => DataQualityMonitoringSignalFeaturesUnionAsAllFeatures(
      item,
    ),
    FeatureSubset item =>
      DataQualityMonitoringSignalFeaturesUnionAsFeatureSubset(item),
    TopNFeaturesByAttribution item =>
      DataQualityMonitoringSignalFeaturesUnionAsTopNFeaturesByAttribution(item),
    Map map => pulumi.decodeObject(
      map,
      DataQualityMonitoringSignalFeaturesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataQualityMonitoringSignalFeaturesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['filterType']) {
    'AllFeatures' => DataQualityMonitoringSignalFeaturesUnionAsAllFeatures(
      AllFeatures.fromMap(map),
    ),
    'FeatureSubset' => DataQualityMonitoringSignalFeaturesUnionAsFeatureSubset(
      FeatureSubset.fromMap(map),
    ),
    'TopNByAttribution' =>
      DataQualityMonitoringSignalFeaturesUnionAsTopNFeaturesByAttribution(
        TopNFeaturesByAttribution.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataQualityMonitoringSignalFeaturesUnion discriminator',
    ),
  };
}

final class const DataQualityMonitoringSignalFeaturesUnionAsAllFeatures(
  final AllFeatures value,
) extends DataQualityMonitoringSignalFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'AllFeatures',
    ...value.toMap(),
  };
}

final class const DataQualityMonitoringSignalFeaturesUnionAsFeatureSubset(
  final FeatureSubset value,
) extends DataQualityMonitoringSignalFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'FeatureSubset',
    ...value.toMap(),
  };
}

final class const DataQualityMonitoringSignalFeaturesUnionAsTopNFeaturesByAttribution(
  final TopNFeaturesByAttribution value,
) extends DataQualityMonitoringSignalFeaturesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'filterType': 'TopNByAttribution',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'dataType' wire property.
sealed class DataQualityMonitoringSignalMetricThresholdsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataQualityMonitoringSignalMetricThresholdsUnion item => item,
    CategoricalDataQualityMetricThreshold item =>
      DataQualityMonitoringSignalMetricThresholdsUnionAsCategoricalDataQualityMetricThreshold(
        item,
      ),
    NumericalDataQualityMetricThreshold item =>
      DataQualityMonitoringSignalMetricThresholdsUnionAsNumericalDataQualityMetricThreshold(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataQualityMonitoringSignalMetricThresholdsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataQualityMonitoringSignalMetricThresholdsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataType']) {
    'Categorical' =>
      DataQualityMonitoringSignalMetricThresholdsUnionAsCategoricalDataQualityMetricThreshold(
        CategoricalDataQualityMetricThreshold.fromMap(map),
      ),
    'Numerical' =>
      DataQualityMonitoringSignalMetricThresholdsUnionAsNumericalDataQualityMetricThreshold(
        NumericalDataQualityMetricThreshold.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataQualityMonitoringSignalMetricThresholdsUnion discriminator',
    ),
  };
}

final class const DataQualityMonitoringSignalMetricThresholdsUnionAsCategoricalDataQualityMetricThreshold(
  final CategoricalDataQualityMetricThreshold value,
) extends DataQualityMonitoringSignalMetricThresholdsUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'Categorical', ...value.toMap()};
}

final class const DataQualityMonitoringSignalMetricThresholdsUnionAsNumericalDataQualityMetricThreshold(
  final NumericalDataQualityMetricThreshold value,
) extends DataQualityMonitoringSignalMetricThresholdsUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'Numerical', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class DataQualityMonitoringSignalProductionDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataQualityMonitoringSignalProductionDataUnion item => item,
    FixedInputData item =>
      DataQualityMonitoringSignalProductionDataUnionAsFixedInputData(item),
    RollingInputData item =>
      DataQualityMonitoringSignalProductionDataUnionAsRollingInputData(item),
    StaticInputData item =>
      DataQualityMonitoringSignalProductionDataUnionAsStaticInputData(item),
    Map map => pulumi.decodeObject(
      map,
      DataQualityMonitoringSignalProductionDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataQualityMonitoringSignalProductionDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' => DataQualityMonitoringSignalProductionDataUnionAsFixedInputData(
      FixedInputData.fromMap(map),
    ),
    'Rolling' =>
      DataQualityMonitoringSignalProductionDataUnionAsRollingInputData(
        RollingInputData.fromMap(map),
      ),
    'Static' => DataQualityMonitoringSignalProductionDataUnionAsStaticInputData(
      StaticInputData.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DataQualityMonitoringSignalProductionDataUnion discriminator',
    ),
  };
}

final class const DataQualityMonitoringSignalProductionDataUnionAsFixedInputData(
  final FixedInputData value,
) extends DataQualityMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const DataQualityMonitoringSignalProductionDataUnionAsRollingInputData(
  final RollingInputData value,
) extends DataQualityMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const DataQualityMonitoringSignalProductionDataUnionAsStaticInputData(
  final StaticInputData value,
) extends DataQualityMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class DataQualityMonitoringSignalReferenceDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataQualityMonitoringSignalReferenceDataUnion item => item,
    FixedInputData item =>
      DataQualityMonitoringSignalReferenceDataUnionAsFixedInputData(item),
    RollingInputData item =>
      DataQualityMonitoringSignalReferenceDataUnionAsRollingInputData(item),
    StaticInputData item =>
      DataQualityMonitoringSignalReferenceDataUnionAsStaticInputData(item),
    Map map => pulumi.decodeObject(
      map,
      DataQualityMonitoringSignalReferenceDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataQualityMonitoringSignalReferenceDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' => DataQualityMonitoringSignalReferenceDataUnionAsFixedInputData(
      FixedInputData.fromMap(map),
    ),
    'Rolling' =>
      DataQualityMonitoringSignalReferenceDataUnionAsRollingInputData(
        RollingInputData.fromMap(map),
      ),
    'Static' => DataQualityMonitoringSignalReferenceDataUnionAsStaticInputData(
      StaticInputData.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DataQualityMonitoringSignalReferenceDataUnion discriminator',
    ),
  };
}

final class const DataQualityMonitoringSignalReferenceDataUnionAsFixedInputData(
  final FixedInputData value,
) extends DataQualityMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const DataQualityMonitoringSignalReferenceDataUnionAsRollingInputData(
  final RollingInputData value,
) extends DataQualityMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const DataQualityMonitoringSignalReferenceDataUnionAsStaticInputData(
  final StaticInputData value,
) extends DataQualityMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}
