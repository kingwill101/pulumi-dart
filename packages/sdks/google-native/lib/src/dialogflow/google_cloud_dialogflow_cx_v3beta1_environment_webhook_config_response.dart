// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_webhook_response.dart';

/// Configuration for webhooks.
class const GoogleCloudDialogflowCxV3beta1EnvironmentWebhookConfigResponse({
  /// The list of webhooks to override for the agent environment. The webhook must exist in the agent. You can override fields in `generic_web_service` and `service_directory`.
  required final pulumi.Input<
    List<GoogleCloudDialogflowCxV3beta1WebhookResponse>
  >
  webhookOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'webhookOverrides':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowCxV3beta1WebhookResponse>,
            List<Map<String, dynamic>>
          >(
            webhookOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowCxV3beta1WebhookResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      webhookOverrides: pulumi.decodeInput(
        map['webhookOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowCxV3beta1WebhookResponse.fromMap,
        ),
      ),
    );
  }
}
