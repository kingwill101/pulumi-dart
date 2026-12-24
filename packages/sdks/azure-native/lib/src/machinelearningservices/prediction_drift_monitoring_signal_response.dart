import 'package:pulumi/pulumi.dart' as pulumi;

import 'fixed_input_data_response.dart';
import 'rolling_input_data_response.dart';
import 'static_input_data_response.dart';

class const PredictionDriftMonitoringSignalResponse({
  /// A dictionary that maps feature names to their respective data types.
  final pulumi.Input<Map<String, String>?>? featureDataTypeOverride,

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

  /// Expected value is 'PredictionDrift'.
  required final pulumi.Input<String> signalType,
}) {
  /// Typed view of [productionData].
  pulumi.Output<PredictionDriftMonitoringSignalResponseProductionDataUnion>
  get productionDataValue =>
      pulumi.decodeUnionInput<
        PredictionDriftMonitoringSignalResponseProductionDataUnion
      >(
        productionData,
        PredictionDriftMonitoringSignalResponseProductionDataUnion.fromValue,
      );

  /// Typed view of [referenceData].
  pulumi.Output<PredictionDriftMonitoringSignalResponseReferenceDataUnion>
  get referenceDataValue =>
      pulumi.decodeUnionInput<
        PredictionDriftMonitoringSignalResponseReferenceDataUnion
      >(
        referenceData,
        PredictionDriftMonitoringSignalResponseReferenceDataUnion.fromValue,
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
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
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

/// Typed variants selected by the 'inputDataType' wire property.
sealed class PredictionDriftMonitoringSignalResponseProductionDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PredictionDriftMonitoringSignalResponseProductionDataUnion item => item,
    FixedInputDataResponse item =>
      PredictionDriftMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
        item,
      ),
    RollingInputDataResponse item =>
      PredictionDriftMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
        item,
      ),
    StaticInputDataResponse item =>
      PredictionDriftMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      PredictionDriftMonitoringSignalResponseProductionDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PredictionDriftMonitoringSignalResponseProductionDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      PredictionDriftMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
        FixedInputDataResponse.fromMap(map),
      ),
    'Rolling' =>
      PredictionDriftMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
        RollingInputDataResponse.fromMap(map),
      ),
    'Static' =>
      PredictionDriftMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
        StaticInputDataResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PredictionDriftMonitoringSignalResponseProductionDataUnion discriminator',
    ),
  };
}

final class const PredictionDriftMonitoringSignalResponseProductionDataUnionAsFixedInputDataResponse(
  final FixedInputDataResponse value,
) extends PredictionDriftMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const PredictionDriftMonitoringSignalResponseProductionDataUnionAsRollingInputDataResponse(
  final RollingInputDataResponse value,
) extends PredictionDriftMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const PredictionDriftMonitoringSignalResponseProductionDataUnionAsStaticInputDataResponse(
  final StaticInputDataResponse value,
) extends PredictionDriftMonitoringSignalResponseProductionDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}

/// Typed variants selected by the 'inputDataType' wire property.
sealed class PredictionDriftMonitoringSignalResponseReferenceDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    PredictionDriftMonitoringSignalResponseReferenceDataUnion item => item,
    FixedInputDataResponse item =>
      PredictionDriftMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
        item,
      ),
    RollingInputDataResponse item =>
      PredictionDriftMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
        item,
      ),
    StaticInputDataResponse item =>
      PredictionDriftMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      PredictionDriftMonitoringSignalResponseReferenceDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid PredictionDriftMonitoringSignalResponseReferenceDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['inputDataType']) {
    'Fixed' =>
      PredictionDriftMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
        FixedInputDataResponse.fromMap(map),
      ),
    'Rolling' =>
      PredictionDriftMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
        RollingInputDataResponse.fromMap(map),
      ),
    'Static' =>
      PredictionDriftMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
        StaticInputDataResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown PredictionDriftMonitoringSignalResponseReferenceDataUnion discriminator',
    ),
  };
}

final class const PredictionDriftMonitoringSignalResponseReferenceDataUnionAsFixedInputDataResponse(
  final FixedInputDataResponse value,
) extends PredictionDriftMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Fixed', ...value.toMap()};
}

final class const PredictionDriftMonitoringSignalResponseReferenceDataUnionAsRollingInputDataResponse(
  final RollingInputDataResponse value,
) extends PredictionDriftMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'inputDataType': 'Rolling',
    ...value.toMap(),
  };
}

final class const PredictionDriftMonitoringSignalResponseReferenceDataUnionAsStaticInputDataResponse(
  final StaticInputDataResponse value,
) extends PredictionDriftMonitoringSignalResponseReferenceDataUnion {
  @override
  Map<String, dynamic> toMap() => {'inputDataType': 'Static', ...value.toMap()};
}
