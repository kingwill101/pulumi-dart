import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_attribution_metric_threshold.dart';
import 'feature_importance_settings.dart';
import 'fixed_input_data.dart';
import 'rolling_input_data.dart';
import 'static_input_data.dart';

class const FeatureAttributionDriftMonitoringSignal({
  /// A dictionary that maps feature names to their respective data types.
  final pulumi.Input<Map<String, dynamic>?>? featureDataTypeOverride,

  /// [Required] The settings for computing feature importance.
  required final pulumi.Input<FeatureImportanceSettings>
  featureImportanceSettings,

  /// [Required] A list of metrics to calculate and their associated thresholds.
  required final pulumi.Input<FeatureAttributionMetricThreshold>
  metricThreshold,

  /// The current notification mode for this signal.
  final pulumi.Input<List<dynamic>?>? notificationTypes,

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
    List<FeatureAttributionDriftMonitoringSignalProductionDataUnion>
  >
  get productionDataValue => productionData
      .toOutput()
      .apply<List<FeatureAttributionDriftMonitoringSignalProductionDataUnion>>(
        (items) =>
            pulumi.decodeList<
              FeatureAttributionDriftMonitoringSignalProductionDataUnion
            >(
              items,
              FeatureAttributionDriftMonitoringSignalProductionDataUnion
                  .fromValue,
            ),
      );

  /// Typed view of [referenceData].
  pulumi.Output<FeatureAttributionDriftMonitoringSignalReferenceDataUnion>
  get referenceDataValue =>
      pulumi.decodeUnionInput<
        FeatureAttributionDriftMonitoringSignalReferenceDataUnion
      >(
        referenceData,
        FeatureAttributionDriftMonitoringSignalReferenceDataUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureDataTypeOverride': ?featureDataTypeOverride,
      'featureImportanceSettings':
          pulumi.Input.mapInputValue<
            FeatureImportanceSettings,
            Map<String, dynamic>
          >(featureImportanceSettings, (value) => value.toMap()),
      'metricThreshold':
          pulumi.Input.mapInputValue<
            FeatureAttributionMetricThreshold,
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
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      featureImportanceSettings: pulumi.decodeObjectInput(
        map['featureImportanceSettings'],
        FeatureImportanceSettings.fromMap,
      ),
      metricThreshold: pulumi.decodeObjectInput(
        map['metricThreshold'],
        FeatureAttributionMetricThreshold.fromMap,
      ),
      notificationTypes: pulumi.decodeOptionalInput(
        map['notificationTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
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
sealed class FeatureAttributionDriftMonitoringSignalProductionDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FeatureAttributionDriftMonitoringSignalProductionDataUnion item => item,
    FixedInputData item =>
      FeatureAttributionDriftMonitoringSignalProductionDataUnionAsFixedInputData(
        item,
      ),
    RollingInputData item =>
      FeatureAttributionDriftMonitoringSignalProductionDataUnionAsRollingInputData(
        item,
      ),
    StaticInputData item =>
      FeatureAttributionDriftMonitoringSignalProductionDataUnionAsStaticInputData(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FeatureAttributionDriftMonitoringSignalProductionDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FeatureAttributionDriftMonitoringSignalProductionDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      FeatureAttributionDriftMonitoringSignalProductionDataUnionAsFixedInputData(
        FixedInputData.fromMap(map),
      ),
    'Rolling' =>
      FeatureAttributionDriftMonitoringSignalProductionDataUnionAsRollingInputData(
        RollingInputData.fromMap(map),
      ),
    'Static' =>
      FeatureAttributionDriftMonitoringSignalProductionDataUnionAsStaticInputData(
        StaticInputData.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FeatureAttributionDriftMonitoringSignalProductionDataUnion discriminator',
    ),
  };
}

final class const FeatureAttributionDriftMonitoringSignalProductionDataUnionAsFixedInputData(
  final FixedInputData value,
) extends FeatureAttributionDriftMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const FeatureAttributionDriftMonitoringSignalProductionDataUnionAsRollingInputData(
  final RollingInputData value,
) extends FeatureAttributionDriftMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const FeatureAttributionDriftMonitoringSignalProductionDataUnionAsStaticInputData(
  final StaticInputData value,
) extends FeatureAttributionDriftMonitoringSignalProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class FeatureAttributionDriftMonitoringSignalReferenceDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FeatureAttributionDriftMonitoringSignalReferenceDataUnion item => item,
    FixedInputData item =>
      FeatureAttributionDriftMonitoringSignalReferenceDataUnionAsFixedInputData(
        item,
      ),
    RollingInputData item =>
      FeatureAttributionDriftMonitoringSignalReferenceDataUnionAsRollingInputData(
        item,
      ),
    StaticInputData item =>
      FeatureAttributionDriftMonitoringSignalReferenceDataUnionAsStaticInputData(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      FeatureAttributionDriftMonitoringSignalReferenceDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FeatureAttributionDriftMonitoringSignalReferenceDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      FeatureAttributionDriftMonitoringSignalReferenceDataUnionAsFixedInputData(
        FixedInputData.fromMap(map),
      ),
    'Rolling' =>
      FeatureAttributionDriftMonitoringSignalReferenceDataUnionAsRollingInputData(
        RollingInputData.fromMap(map),
      ),
    'Static' =>
      FeatureAttributionDriftMonitoringSignalReferenceDataUnionAsStaticInputData(
        StaticInputData.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FeatureAttributionDriftMonitoringSignalReferenceDataUnion discriminator',
    ),
  };
}

final class const FeatureAttributionDriftMonitoringSignalReferenceDataUnionAsFixedInputData(
  final FixedInputData value,
) extends FeatureAttributionDriftMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const FeatureAttributionDriftMonitoringSignalReferenceDataUnionAsRollingInputData(
  final RollingInputData value,
) extends FeatureAttributionDriftMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const FeatureAttributionDriftMonitoringSignalReferenceDataUnionAsStaticInputData(
  final StaticInputData value,
) extends FeatureAttributionDriftMonitoringSignalReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}
