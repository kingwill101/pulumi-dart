// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Alert notification source
class const NotificationsSourceAlert({
  /// Defines the minimal alert severity which will be sent as email notifications
  final pulumi.Input<dynamic>? minimalSeverity,

  /// The source type that will trigger the notification
  /// Expected value is 'Alert'.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimalSeverity': ?minimalSeverity,
      'sourceType': sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimalSeverity: pulumi.decodeOptionalInput(
        map['minimalSeverity'],
        (value) => value,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
