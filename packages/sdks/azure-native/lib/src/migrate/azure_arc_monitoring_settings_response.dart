// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Arc Monitoring settings.
class const AzureArcMonitoringSettingsResponse({
  /// Number of alert rules settings.
  required final pulumi.Input<int> alertRulesCount,

  /// Logs volume settings.
  required final pulumi.Input<double> logsVolumeInGB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRulesCount': alertRulesCount,
      'logsVolumeInGB': logsVolumeInGB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRulesCount: pulumi.decodeInput(
        map['alertRulesCount'],
        pulumi.decodeInt,
      ),
      logsVolumeInGB: pulumi.decodeInput(
        map['logsVolumeInGB'],
        pulumi.decodeNumber,
      ),
    );
  }
}
