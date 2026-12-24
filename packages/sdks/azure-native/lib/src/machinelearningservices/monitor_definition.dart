import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_monitoring_signal.dart';
import 'data_drift_monitoring_signal.dart';
import 'data_quality_monitoring_signal.dart';
import 'feature_attribution_drift_monitoring_signal.dart';
import 'monitor_notification_settings.dart';
import 'monitor_serverless_spark_compute.dart';
import 'monitoring_target.dart';
import 'prediction_drift_monitoring_signal.dart';

class const MonitorDefinition({
  /// The monitor's notification settings.
  final pulumi.Input<MonitorNotificationSettings?>? alertNotificationSettings,

  /// [Required] The ARM resource ID of the compute resource to run the monitoring job on.
  required final pulumi.Input<MonitorServerlessSparkCompute>
  computeConfiguration,

  /// The entities targeted by the monitor.
  final pulumi.Input<MonitoringTarget?>? monitoringTarget,

  /// [Required] The signals to monitor.
  required final pulumi.Input<Map<String, dynamic>> signals,
}) {
  /// Typed view of [signals].
  pulumi.Output<Map<String, MonitorDefinitionSignalsUnion>> get signalsValue =>
      signals.toOutput().apply<Map<String, MonitorDefinitionSignalsUnion>>(
        (items) => pulumi.decodeMap<MonitorDefinitionSignalsUnion>(
          items,
          MonitorDefinitionSignalsUnion.fromValue,
        ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertNotificationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorNotificationSettings,
            Map<String, dynamic>
          >(alertNotificationSettings, (value) => value.toMap()),
      'computeConfiguration':
          pulumi.Input.mapInputValue<
            MonitorServerlessSparkCompute,
            Map<String, dynamic>
          >(computeConfiguration, (value) => value.toMap()),
      'monitoringTarget':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringTarget,
            Map<String, dynamic>
          >(monitoringTarget, (value) => value.toMap()),
      'signals': signals,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertNotificationSettings: pulumi.decodeOptionalObjectInput(
        map['alertNotificationSettings'],
        MonitorNotificationSettings.fromMap,
      ),
      computeConfiguration: pulumi.decodeObjectInput(
        map['computeConfiguration'],
        MonitorServerlessSparkCompute.fromMap,
      ),
      monitoringTarget: pulumi.decodeOptionalObjectInput(
        map['monitoringTarget'],
        MonitoringTarget.fromMap,
      ),
      signals: pulumi.decodeInput(
        map['signals'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}

/// Typed variants selected by the 'signalType' wire property.
sealed class MonitorDefinitionSignalsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MonitorDefinitionSignalsUnion item => item,
    CustomMonitoringSignal item =>
      MonitorDefinitionSignalsUnionAsCustomMonitoringSignal(item),
    DataDriftMonitoringSignal item =>
      MonitorDefinitionSignalsUnionAsDataDriftMonitoringSignal(item),
    DataQualityMonitoringSignal item =>
      MonitorDefinitionSignalsUnionAsDataQualityMonitoringSignal(item),
    FeatureAttributionDriftMonitoringSignal item =>
      MonitorDefinitionSignalsUnionAsFeatureAttributionDriftMonitoringSignal(
        item,
      ),
    PredictionDriftMonitoringSignal item =>
      MonitorDefinitionSignalsUnionAsPredictionDriftMonitoringSignal(item),
    Map map => pulumi.decodeObject(map, MonitorDefinitionSignalsUnion.fromMap),
    _ => throw FormatException('Invalid MonitorDefinitionSignalsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['signalType']) {
    'Custom' => MonitorDefinitionSignalsUnionAsCustomMonitoringSignal(
      CustomMonitoringSignal.fromMap(map),
    ),
    'DataDrift' => MonitorDefinitionSignalsUnionAsDataDriftMonitoringSignal(
      DataDriftMonitoringSignal.fromMap(map),
    ),
    'DataQuality' => MonitorDefinitionSignalsUnionAsDataQualityMonitoringSignal(
      DataQualityMonitoringSignal.fromMap(map),
    ),
    'FeatureAttributionDrift' =>
      MonitorDefinitionSignalsUnionAsFeatureAttributionDriftMonitoringSignal(
        FeatureAttributionDriftMonitoringSignal.fromMap(map),
      ),
    'PredictionDrift' =>
      MonitorDefinitionSignalsUnionAsPredictionDriftMonitoringSignal(
        PredictionDriftMonitoringSignal.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MonitorDefinitionSignalsUnion discriminator',
    ),
  };
}

final class const MonitorDefinitionSignalsUnionAsCustomMonitoringSignal(
  final CustomMonitoringSignal value,
) extends MonitorDefinitionSignalsUnion {
  @override
  Map<String, dynamic> toMap() => {'signalType': 'Custom', ...value.toMap()};
}

final class const MonitorDefinitionSignalsUnionAsDataDriftMonitoringSignal(
  final DataDriftMonitoringSignal value,
) extends MonitorDefinitionSignalsUnion {
  @override
  Map<String, dynamic> toMap() => {'signalType': 'DataDrift', ...value.toMap()};
}

final class const MonitorDefinitionSignalsUnionAsDataQualityMonitoringSignal(
  final DataQualityMonitoringSignal value,
) extends MonitorDefinitionSignalsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalType': 'DataQuality',
    ...value.toMap(),
  };
}

final class const MonitorDefinitionSignalsUnionAsFeatureAttributionDriftMonitoringSignal(
  final FeatureAttributionDriftMonitoringSignal value,
) extends MonitorDefinitionSignalsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalType': 'FeatureAttributionDrift',
    ...value.toMap(),
  };
}

final class const MonitorDefinitionSignalsUnionAsPredictionDriftMonitoringSignal(
  final PredictionDriftMonitoringSignal value,
) extends MonitorDefinitionSignalsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'signalType': 'PredictionDrift',
    ...value.toMap(),
  };
}
