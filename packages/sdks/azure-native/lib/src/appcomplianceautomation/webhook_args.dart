// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appcomplianceautomation_webhook_args_doc}
/// The set of arguments for Webhook.
/// {@endtemplate}
/// {@macro pulumi_appcomplianceautomation_webhook_args_doc}
class const WebhookArgs({
  /// content type
  final pulumi.Input<dynamic>? contentType,

  /// whether to enable ssl verification
  final pulumi.Input<dynamic>? enableSslVerification,

  /// under which event notification should be sent.
  final pulumi.Input<List<dynamic>?>? events,

  /// webhook payload url
  final pulumi.Input<String?>? payloadUrl,

  /// Report Name.
  required final pulumi.Input<String> reportName,

  /// whether to send notification under any event.
  final pulumi.Input<dynamic>? sendAllEvents,

  /// Webhook status.
  final pulumi.Input<dynamic>? status,

  /// whether to update webhookKey.
  final pulumi.Input<dynamic>? updateWebhookKey,

  /// webhook secret token. If not set, this field value is null; otherwise, please set a string value.
  final pulumi.Input<String?>? webhookKey,

  /// Webhook Name.
  final pulumi.Input<String?>? webhookName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'enableSslVerification': ?enableSslVerification,
      'events': ?events,
      'payloadUrl': ?payloadUrl,
      'reportName': reportName,
      'sendAllEvents': ?sendAllEvents,
      'status': ?status,
      'updateWebhookKey': ?updateWebhookKey,
      'webhookKey': ?webhookKey,
      'webhookName': ?webhookName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        (value) => value,
      ),
      enableSslVerification: pulumi.decodeOptionalInput(
        map['enableSslVerification'],
        (value) => value,
      ),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      payloadUrl: pulumi.decodeOptionalInput(
        map['payloadUrl'],
        pulumi.decodeString,
      ),
      reportName: pulumi.decodeInput(map['reportName'], pulumi.decodeString),
      sendAllEvents: pulumi.decodeOptionalInput(
        map['sendAllEvents'],
        (value) => value,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      updateWebhookKey: pulumi.decodeOptionalInput(
        map['updateWebhookKey'],
        (value) => value,
      ),
      webhookKey: pulumi.decodeOptionalInput(
        map['webhookKey'],
        pulumi.decodeString,
      ),
      webhookName: pulumi.decodeOptionalInput(
        map['webhookName'],
        pulumi.decodeString,
      ),
    );
  }
}
