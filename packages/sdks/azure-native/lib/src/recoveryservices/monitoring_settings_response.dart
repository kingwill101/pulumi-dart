// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_monitor_alert_settings_response.dart';
import 'classic_alert_settings_response.dart';

/// Monitoring Settings of the vault
class const MonitoringSettingsResponse({
  /// Settings for Azure Monitor based alerts
  final pulumi.Input<AzureMonitorAlertSettingsResponse?>?
  azureMonitorAlertSettings,

  /// Settings for classic alerts
  final pulumi.Input<ClassicAlertSettingsResponse?>? classicAlertSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureMonitorAlertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AzureMonitorAlertSettingsResponse,
            Map<String, dynamic>
          >(azureMonitorAlertSettings, (value) => value.toMap()),
      'classicAlertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ClassicAlertSettingsResponse,
            Map<String, dynamic>
          >(classicAlertSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureMonitorAlertSettings: pulumi.decodeOptionalObjectInput(
        map['azureMonitorAlertSettings'],
        AzureMonitorAlertSettingsResponse.fromMap,
      ),
      classicAlertSettings: pulumi.decodeOptionalObjectInput(
        map['classicAlertSettings'],
        ClassicAlertSettingsResponse.fromMap,
      ),
    );
  }
}
