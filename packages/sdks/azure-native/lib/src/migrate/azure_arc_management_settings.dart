// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_arc_monitoring_settings.dart';

/// Azure Arc Management settings.
class const AzureArcManagementSettings({
  /// Gets the azure arc monitoring settings.
  required final pulumi.Input<AzureArcMonitoringSettings> monitoringSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'monitoringSettings':
          pulumi.Input.mapInputValue<
            AzureArcMonitoringSettings,
            Map<String, dynamic>
          >(monitoringSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      monitoringSettings: pulumi.decodeObjectInput(
        map['monitoringSettings'],
        AzureArcMonitoringSettings.fromMap,
      ),
    );
  }
}
