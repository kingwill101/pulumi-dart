// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupInsightsConfiguration({
  /// Whether insights are enabled.
  required final pulumi.Input<bool> insightsEnabled,

  /// Whether insight notifications are enabled.
  final pulumi.Input<bool?>? notificationsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'insightsEnabled': insightsEnabled,
      'notificationsEnabled': ?notificationsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      insightsEnabled: pulumi.decodeInput(
        map['insightsEnabled'],
        pulumi.decodeBool,
      ),
      notificationsEnabled: pulumi.decodeOptionalInput(
        map['notificationsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
