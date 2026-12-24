// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Webhook details specific for Azure DevOps
class const AzureDevOpsWebhookResponse({
  /// Send callback on a specified notification event
  final pulumi.Input<String?>? eventType,

  /// Enum to determine the webhook callback service type.
  /// Expected value is 'AzureDevOps'.
  required final pulumi.Input<String> webhookType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventType': ?eventType,
      'webhookType': webhookType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventType: pulumi.decodeOptionalInput(
        map['eventType'],
        pulumi.decodeString,
      ),
      webhookType: pulumi.decodeInput(map['webhookType'], pulumi.decodeString),
    );
  }
}
