import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_monitoring_signal_response.dart';
import 'data_drift_monitoring_signal_response.dart';
import 'data_quality_monitoring_signal_response.dart';
import 'feature_attribution_drift_monitoring_signal_response.dart';
import 'monitor_notification_settings_response.dart';
import 'monitor_serverless_spark_compute_response.dart';
import 'monitoring_target_response.dart';
import 'prediction_drift_monitoring_signal_response.dart';

class const MonitorDefinitionResponse({
  /// The monitor's notification settings.
  final pulumi.Input<MonitorNotificationSettingsResponse?>?
  alertNotificationSettings,

  /// [Required] The ARM resource ID of the compute resource to run the monitoring job on.
  required final pulumi.Input<MonitorServerlessSparkComputeResponse>
  computeConfiguration,

  /// The entities targeted by the monitor.
  final pulumi.Input<MonitoringTargetResponse?>? monitoringTarget,

  /// [Required] The signals to monitor.
  required final pulumi.Input<Map<String, dynamic>> signals,
}) {
  /// Typed view of [signals].
  pulumi.Output<Map<String, MonitorDefinitionResponseSignalsUnion>>
  get signalsValue => signals
      .toOutput()
      .apply<Map<String, MonitorDefinitionResponseSignalsUnion>>(
        (items) => pulumi.decodeMap<MonitorDefinitionResponseSignalsUnion>(
          items,
          MonitorDefinitionResponseSignalsUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertNotificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorNotificationSettingsResponse,
            Map<String, dynamic>
          >(alertNotificationSettings, (value) => value.toMap()),
      'computeConfiguration':
          pulumi.Input.mapInputValue<
            MonitorServerlessSparkComputeResponse,
            Map<String, dynamic>
          >(computeConfiguration, (value) => value.toMap()),
      'monitoringTarget':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringTargetResponse,
            Map<String, dynamic>
          >(monitoringTarget, (value) => value.toMap()),
      'signals': signals,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertNotificationSettings: pulumi.decodeOptionalObjectInput(
        map['alertNotificationSettings'],
        MonitorNotificationSettingsResponse.fromMap,
      ),
      computeConfiguration: pulumi.decodeObjectInput(
        map['computeConfiguration'],
        MonitorServerlessSparkComputeResponse.fromMap,
      ),
      monitoringTarget: pulumi.decodeOptionalObjectInput(
        map['monitoringTarget'],
        MonitoringTargetResponse.fromMap,
      ),
      signals: pulumi.decodeInput(
        map['signals'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'signalType' wire property.
sealed class MonitorDefinitionResponseSignalsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MonitorDefinitionResponseSignalsUnion item => item,
    CustomMonitoringSignalResponse item =>
      MonitorDefinitionResponseSignalsUnionAsCustomMonitoringSignalResponse(
        item,
      ),
    DataDriftMonitoringSignalResponse item =>
      MonitorDefinitionResponseSignalsUnionAsDataDriftMonitoringSignalResponse(
        item,
      ),
    DataQualityMonitoringSignalResponse item =>
      MonitorDefinitionResponseSignalsUnionAsDataQualityMonitoringSignalResponse(
        item,
      ),
    FeatureAttributionDriftMonitoringSignalResponse item =>
      MonitorDefinitionResponseSignalsUnionAsFeatureAttributionDriftMonitoringSignalResponse(
        item,
      ),
    PredictionDriftMonitoringSignalResponse item =>
      MonitorDefinitionResponseSignalsUnionAsPredictionDriftMonitoringSignalResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MonitorDefinitionResponseSignalsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MonitorDefinitionResponseSignalsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['signalType']) {
    'Custom' =>
      MonitorDefinitionResponseSignalsUnionAsCustomMonitoringSignalResponse(
        CustomMonitoringSignalResponse.fromMap(map),
      ),
    'DataDrift' =>
      MonitorDefinitionResponseSignalsUnionAsDataDriftMonitoringSignalResponse(
        DataDriftMonitoringSignalResponse.fromMap(map),
      ),
    'DataQuality' =>
      MonitorDefinitionResponseSignalsUnionAsDataQualityMonitoringSignalResponse(
        DataQualityMonitoringSignalResponse.fromMap(map),
      ),
    'FeatureAttributionDrift' =>
      MonitorDefinitionResponseSignalsUnionAsFeatureAttributionDriftMonitoringSignalResponse(
        FeatureAttributionDriftMonitoringSignalResponse.fromMap(map),
      ),
    'PredictionDrift' =>
      MonitorDefinitionResponseSignalsUnionAsPredictionDriftMonitoringSignalResponse(
        PredictionDriftMonitoringSignalResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MonitorDefinitionResponseSignalsUnion discriminator',
    ),
  };
}

final class const MonitorDefinitionResponseSignalsUnionAsCustomMonitoringSignalResponse(
  final CustomMonitoringSignalResponse value,
) extends MonitorDefinitionResponseSignalsUnion {
  @override
  Map<String, dynamic> toMap() => {'signalType': 'Custom', ...value.toMap()};
}

final class const MonitorDefinitionResponseSignalsUnionAsDataDriftMonitoringSignalResponse(
  final DataDriftMonitoringSignalResponse value,
) extends MonitorDefinitionResponseSignalsUnion {
  @override
  Map<String, dynamic> toMap() => {'signalType': 'DataDrift', ...value.toMap()};
}

final class const MonitorDefinitionResponseSignalsUnionAsDataQualityMonitoringSignalResponse(
  final DataQualityMonitoringSignalResponse value,
) extends MonitorDefinitionResponseSignalsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalType': 'DataQuality',
    ...value.toMap(),
  };
}

final class const MonitorDefinitionResponseSignalsUnionAsFeatureAttributionDriftMonitoringSignalResponse(
  final FeatureAttributionDriftMonitoringSignalResponse value,
) extends MonitorDefinitionResponseSignalsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalType': 'FeatureAttributionDrift',
    ...value.toMap(),
  };
}

final class const MonitorDefinitionResponseSignalsUnionAsPredictionDriftMonitoringSignalResponse(
  final PredictionDriftMonitoringSignalResponse value,
) extends MonitorDefinitionResponseSignalsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalType': 'PredictionDrift',
    ...value.toMap(),
  };
}
