// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_alert_settings.dart';
import 'classic_alert_settings.dart';

/// Monitoring Settings of the vault
class const MonitoringSettings({
  /// Settings for Azure Monitor based alerts
  final pulumi.Input<AzureMonitorAlertSettings?>? azureMonitorAlertSettings,

  /// Settings for classic alerts
  final pulumi.Input<ClassicAlertSettings?>? classicAlertSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorAlertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AzureMonitorAlertSettings,
            Map<String, dynamic>
          >(azureMonitorAlertSettings, (value) => value.toMap()),
      'classicAlertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ClassicAlertSettings,
            Map<String, dynamic>
          >(classicAlertSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorAlertSettings: pulumi.decodeOptionalObjectInput(
        map['azureMonitorAlertSettings'],
        AzureMonitorAlertSettings.fromMap,
      ),
      classicAlertSettings: pulumi.decodeOptionalObjectInput(
        map['classicAlertSettings'],
        ClassicAlertSettings.fromMap,
      ),
    );
  }
}
