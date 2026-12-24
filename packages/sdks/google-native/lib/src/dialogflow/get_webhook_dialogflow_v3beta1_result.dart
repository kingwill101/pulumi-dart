// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_webhook_generic_web_service_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_webhook_service_directory_config_response.dart';

/// Result data returned by getWebhook.
class const GetWebhookDialogflowV3beta1Result({
  /// Indicates whether the webhook is disabled.
  final bool? disabled,

  /// The human-readable name of the webhook, unique within the agent.
  final String? displayName,

  /// Configuration for a generic web service.
  final GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceResponse?
  genericWebService,

  /// The unique identifier of the webhook. Required for the Webhooks.UpdateWebhook method. Webhooks.CreateWebhook populates the name automatically. Format: `projects//locations//agents//webhooks/`.
  final String? name,

  /// Configuration for a [Service Directory](https://cloud.google.com/service-directory) service.
  final GoogleCloudDialogflowCxV3beta1WebhookServiceDirectoryConfigResponse?
  serviceDirectory,

  /// Webhook execution timeout. Execution is considered failed if Dialogflow doesn't receive a response from webhook at the end of the timeout period. Defaults to 5 seconds, maximum allowed timeout is 30 seconds.
  final String? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': ?disabled,
      'displayName': ?displayName,
      'genericWebService': ?genericWebService?.toMap(),
      'name': ?name,
      'serviceDirectory': ?serviceDirectory?.toMap(),
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeOptional(map['disabled'], pulumi.decodeBool),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      genericWebService: pulumi.decodeNullableObject(
        map['genericWebService'],
        GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceDirectory: pulumi.decodeNullableObject(
        map['serviceDirectory'],
        GoogleCloudDialogflowCxV3beta1WebhookServiceDirectoryConfigResponse
            .fromMap,
      ),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeString),
    );
  }
}
