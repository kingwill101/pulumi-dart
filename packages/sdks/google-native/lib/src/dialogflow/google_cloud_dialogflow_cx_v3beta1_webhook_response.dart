// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_webhook_generic_web_service_response.dart';
import 'google_cloud_dialogflow_cx_v3beta1_webhook_service_directory_config_response.dart';

/// Webhooks host the developer's business logic. During a session, webhooks allow the developer to use the data extracted by Dialogflow's natural language processing to generate dynamic responses, validate collected data, or trigger actions on the backend.
class const GoogleCloudDialogflowCxV3beta1WebhookResponse({
  /// Indicates whether the webhook is disabled.
  required final pulumi.Input<bool> disabled,

  /// The human-readable name of the webhook, unique within the agent.
  required final pulumi.Input<String> displayName,

  /// Configuration for a generic web service.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceResponse
  >
  genericWebService,

  /// The unique identifier of the webhook. Required for the Webhooks.UpdateWebhook method. Webhooks.CreateWebhook populates the name automatically. Format: `projects//locations//agents//webhooks/`.
  required final pulumi.Input<String> name,

  /// Configuration for a [Service Directory](https://cloud.google.com/service-directory) service.
  required final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1WebhookServiceDirectoryConfigResponse
  >
  serviceDirectory,

  /// Webhook execution timeout. Execution is considered failed if Dialogflow doesn't receive a response from webhook at the end of the timeout period. Defaults to 5 seconds, maximum allowed timeout is 30 seconds.
  required final pulumi.Input<String> timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabled': disabled,
      'displayName': displayName,
      'genericWebService':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceResponse,
            Map<String, dynamic>
          >(genericWebService, (value) => value.toMap()),
      'name': name,
      'serviceDirectory':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowCxV3beta1WebhookServiceDirectoryConfigResponse,
            Map<String, dynamic>
          >(serviceDirectory, (value) => value.toMap()),
      'timeout': timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      genericWebService: pulumi.decodeObjectInput(
        map['genericWebService'],
        GoogleCloudDialogflowCxV3beta1WebhookGenericWebServiceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serviceDirectory: pulumi.decodeObjectInput(
        map['serviceDirectory'],
        GoogleCloudDialogflowCxV3beta1WebhookServiceDirectoryConfigResponse
            .fromMap,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
    );
  }
}
