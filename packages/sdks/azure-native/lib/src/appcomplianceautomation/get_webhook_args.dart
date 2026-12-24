// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appcomplianceautomation_get_webhook_args_doc}
/// Arguments for getWebhook.
/// {@endtemplate}
/// {@macro pulumi_appcomplianceautomation_get_webhook_args_doc}
class const GetWebhookArgs({
  /// Report Name.
  required final pulumi.Input<String> reportName,

  /// Webhook Name.
  required final pulumi.Input<String> webhookName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reportName': reportName,
      'webhookName': webhookName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reportName: pulumi.decodeInput(map['reportName'], pulumi.decodeString),
      webhookName: pulumi.decodeInput(map['webhookName'], pulumi.decodeString),
    );
  }
}
