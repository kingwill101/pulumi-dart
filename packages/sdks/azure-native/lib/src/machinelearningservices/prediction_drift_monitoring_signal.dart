import 'package:pulumi/pulumi.dart' as pulumi;

import 'categorical_prediction_drift_metric_threshold.dart';
import 'fixed_input_data.dart';
import 'numerical_prediction_drift_metric_threshold.dart';
import 'rolling_input_data.dart';
import 'static_input_data.dart';

class const PredictionDriftMonitoringSignal({
  /// A dictionary that maps feature names to their respective data types.
  final pulumi.Input<Map<String, dynamic>?>? featureDataTypeOverride,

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

  /// Expected value is 'PredictionDrift'.
  required final pulumi.Input<String> signalType,
}) {
  /// Typed view of [metricThresholds].
  pulumi.Output<List<PredictionDriftMonitoringSignalMetricThresholdsUnion>>
  get metricThresholdsValue => metricThresholds
      .toOutput()
      .apply<List<PredictionDriftMonitoringSignalMetricThresholdsUnion>>(
        (items) => pulumi
            .decodeList<PredictionDriftMonitoringSignalMetricThresholdsUnion>(
              items,
              PredictionDriftMonitoringSignalMetricThresholdsUnion.fromValue,
            ),
      );

  /// Typed view of [productionData].
  pulumi.Output<PredictionDriftMonitoringSignalProductionDataUnion>
  get productionDataValue => pulumi
      .decodeUnionInput<PredictionDriftMonitoringSignalProductionDataUnion>(
        productionData,
        PredictionDriftMonitoringSignalProductionDataUnion.fromValue,
      );

  /// Typed view of [referenceData].
  pulumi.Output<PredictionDriftMonitoringSignalReferenceDataUnion>
  get referenceDataValue => pulumi
      .decodeUnionInput<PredictionDriftMonitoringSignalReferenceDataUnion>(
        referenceData,
        PredictionDriftMonitoringSignalReferenceDataUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureDataTypeOverride': ?featureDataTypeOverride,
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

/// Typed variants selected by the 'dataType' wire property.
sealed class PredictionDriftMonitoringSignalMetricThresholdsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PredictionDriftMonitoringSignalMetricThresholdsUnion item => item,
    CategoricalPredictionDriftMetricThreshold item =>
      PredictionDriftMonitoringSignalMetricThresholdsUnionAsCategoricalPredictionDriftMetricThreshold(
        item,
      ),
    NumericalPredictionDriftMetricThreshold item =>
      PredictionDriftMonitoringSignalMetricThresholdsUnionAsNumericalPredictionDriftMetricThreshold(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      PredictionDriftMonitoringSignalMetricThresholdsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PredictionDriftMonitoringSignalMetricThresholdsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['dataType']) {
    'Categorical' =>
      PredictionDriftMonitoringSignalMetricThresholdsUnionAsCategoricalPredictionDriftMetricThreshold(
        CategoricalPredictionDriftMetricThreshold.fromMap(map),
      ),
    'Numerical' =>
      PredictionDriftMonitoringSignalMetricThresholdsUnionAsNumericalPredictionDriftMetricThreshold(
        NumericalPredictionDriftMetricThreshold.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PredictionDriftMonitoringSignalMetricThresholdsUnion discriminator',
    ),
  };
}

final class const PredictionDriftMonitoringSignalMetricThresholdsUnionAsCategoricalPredictionDriftMetricThreshold(
  final CategoricalPredictionDriftMetricThreshold value,
) extends PredictionDriftMonitoringSignalMetricThresholdsUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'Categorical', ...value.toMap()};
}

final class const PredictionDriftMonitoringSignalMetricThresholdsUnionAsNumericalPredictionDriftMetricThreshold(
  final NumericalPredictionDriftMetricThreshold value,
) extends PredictionDriftMonitoringSignalMetricThresholdsUnion {
  @override
  Map<String, dynamic> toMap() => {'dataType': 'Numerical', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class PredictionDriftMonitoringSignalProductionDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PredictionDriftMonitoringSignalProductionDataUnion item => item,
    FixedInputData item =>
      PredictionDriftMonitoringSignalProductionDataUnionAsFixedInputData(item),
    RollingInputData item =>
      PredictionDriftMonitoringSignalProductionDataUnionAsRollingInputData(
        item,
      ),
    StaticInputData item =>
      PredictionDriftMonitoringSignalProductionDataUnionAsStaticInputData(item),
    Map map => pulumi.decodeObject(
      map,
      PredictionDriftMonitoringSignalProductionDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PredictionDriftMonitoringSignalProductionDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      PredictionDriftMonitoringSignalProductionDataUnionAsFixedInputData(
        FixedInputData.fromMap(map),
      ),
    'Rolling' =>
      PredictionDriftMonitoringSignalProductionDataUnionAsRollingInputData(
        RollingInputData.fromMap(map),
      ),
    'Static' =>
      PredictionDriftMonitoringSignalProductionDataUnionAsStaticInputData(
        StaticInputData.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PredictionDriftMonitoringSignalProductionDataUnion discriminator',
    ),
  };
}

final class const PredictionDriftMonitoringSignalProductionDataUnionAsFixedInputData(
  final FixedInputData value,
) extends PredictionDriftMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const PredictionDriftMonitoringSignalProductionDataUnionAsRollingInputData(
  final RollingInputData value,
) extends PredictionDriftMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const PredictionDriftMonitoringSignalProductionDataUnionAsStaticInputData(
  final StaticInputData value,
) extends PredictionDriftMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class PredictionDriftMonitoringSignalReferenceDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PredictionDriftMonitoringSignalReferenceDataUnion item => item,
    FixedInputData item =>
      PredictionDriftMonitoringSignalReferenceDataUnionAsFixedInputData(item),
    RollingInputData item =>
      PredictionDriftMonitoringSignalReferenceDataUnionAsRollingInputData(item),
    StaticInputData item =>
      PredictionDriftMonitoringSignalReferenceDataUnionAsStaticInputData(item),
    Map map => pulumi.decodeObject(
      map,
      PredictionDriftMonitoringSignalReferenceDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PredictionDriftMonitoringSignalReferenceDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      PredictionDriftMonitoringSignalReferenceDataUnionAsFixedInputData(
        FixedInputData.fromMap(map),
      ),
    'Rolling' =>
      PredictionDriftMonitoringSignalReferenceDataUnionAsRollingInputData(
        RollingInputData.fromMap(map),
      ),
    'Static' =>
      PredictionDriftMonitoringSignalReferenceDataUnionAsStaticInputData(
        StaticInputData.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PredictionDriftMonitoringSignalReferenceDataUnion discriminator',
    ),
  };
}

final class const PredictionDriftMonitoringSignalReferenceDataUnionAsFixedInputData(
  final FixedInputData value,
) extends PredictionDriftMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const PredictionDriftMonitoringSignalReferenceDataUnionAsRollingInputData(
  final RollingInputData value,
) extends PredictionDriftMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const PredictionDriftMonitoringSignalReferenceDataUnionAsStaticInputData(
  final StaticInputData value,
) extends PredictionDriftMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}
