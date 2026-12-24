// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Webhook notification of an autoscale event.
class const WebhookNotificationResponse({
  /// a property bag of settings. This value can be empty.
  final pulumi.Input<Map<String, String>?>? properties,

  /// the service address to receive the notification.
  final pulumi.Input<String?>? serviceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties': ?properties,
      'serviceUri': ?serviceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceUri: pulumi.decodeOptionalInput(
        map['serviceUri'],
        pulumi.decodeString,
      ),
    );
  }
}
