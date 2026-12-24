// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for classic alerts
class const ClassicAlertSettings({
  final pulumi.Input<dynamic>? alertsForCriticalOperations,
  final pulumi.Input<dynamic>? emailNotificationsForSiteRecovery,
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
        (value) => value,
      ),
      emailNotificationsForSiteRecovery: pulumi.decodeOptionalInput(
        map['emailNotificationsForSiteRecovery'],
        (value) => value,
      ),
    );
  }
}
