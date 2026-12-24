// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_alert_settings.dart';

/// Monitoring Settings
class const MonitoringSettings({
  /// Settings for Azure Monitor based alerts
  final pulumi.Input<AzureMonitorAlertSettings?>? azureMonitorAlertSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorAlertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AzureMonitorAlertSettings,
            Map<String, dynamic>
          >(azureMonitorAlertSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorAlertSettings: pulumi.decodeOptionalObjectInput(
        map['azureMonitorAlertSettings'],
        AzureMonitorAlertSettings.fromMap,
      ),
    );
  }
}
