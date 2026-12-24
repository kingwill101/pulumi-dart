import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for Azure Monitor based alerts
class const AzureMonitorAlertSettingsResponse({
  final pulumi.Input<String?>? alertsForAllJobFailures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertsForAllJobFailures': ?alertsForAllJobFailures,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertsForAllJobFailures: pulumi.decodeOptionalInput(
        map['alertsForAllJobFailures'],
        pulumi.decodeString,
      ),
    );
  }
}
