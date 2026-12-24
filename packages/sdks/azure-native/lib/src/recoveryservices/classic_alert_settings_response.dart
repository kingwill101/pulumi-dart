// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for classic alerts
class const ClassicAlertSettingsResponse({
  final pulumi.Input<String?>? alertsForCriticalOperations,
  final pulumi.Input<String?>? emailNotificationsForSiteRecovery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertsForCriticalOperations': ?alertsForCriticalOperations,
      'emailNotificationsForSiteRecovery': ?emailNotificationsForSiteRecovery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertsForCriticalOperations: pulumi.decodeOptionalInput(
        map['alertsForCriticalOperations'],
        pulumi.decodeString,
      ),
      emailNotificationsForSiteRecovery: pulumi.decodeOptionalInput(
        map['emailNotificationsForSiteRecovery'],
        pulumi.decodeString,
      ),
    );
  }
}
