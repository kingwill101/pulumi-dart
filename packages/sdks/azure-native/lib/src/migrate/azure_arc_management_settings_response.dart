// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_arc_monitoring_settings_response.dart';

/// Azure Arc Management settings.
class const AzureArcManagementSettingsResponse({
  /// Gets the azure arc monitoring settings.
  required final pulumi.Input<AzureArcMonitoringSettingsResponse>
  monitoringSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitoringSettings':
          pulumi.Input.mapInputValue<
            AzureArcMonitoringSettingsResponse,
            Map<String, dynamic>
          >(monitoringSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitoringSettings: pulumi.decodeObjectInput(
        map['monitoringSettings'],
        AzureArcMonitoringSettingsResponse.fromMap,
      ),
    );
  }
}
