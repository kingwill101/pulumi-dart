// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_webhook_generic_web_service.dart';
import 'google_cloud_dialogflow_cx_v3beta1_webhook_service_directory_config.dart';

/// {@template pulumi_dialogflow_v3beta1_webhook_dialogflow_v3beta1_args_doc}
/// The set of arguments for Webhook.
/// {@endtemplate}
/// {@macro pulumi_dialogflow_v3beta1_webhook_dialogflow_v3beta1_args_doc}
class const WebhookDialogflowV3beta1Args({
  required final pulumi.Input<String> agentId,

  /// Indicates whether the webhook is disabled.
  final pulumi.Input<bool?>? disabled,

  /// The human-readable name of the webhook, unique within the agent.
  required final pulumi.Input<String> displayName,

  /// Configuration for a generic web service.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1WebhookGenericWebService?>?
  genericWebService,
  final pulumi.Input<String?>? location,

  /// The unique identifier of the webhook. Required for the Webhooks.UpdateWebhook method. Webhooks.CreateWebhook populates the name automatically. Format: `projects//locations//agents//webhooks/`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Configuration for a [Service Directory](https://cloud.google.com/service-directory) service.
  final pulumi.Input<
    GoogleCloudDialogflowCxV3beta1WebhookServiceDirectoryConfig?
  >?
  serviceDirectory,

  /// Webhook execution timeout. Execution is considered failed if Dialogflow doesn't receive a response from webhook at the end of the timeout period. Defaults to 5 seconds, maximum allowed timeout is 30 seconds.
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'disabled': ?disabled,
      'displayName': displayName,
      'genericWebService':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1WebhookGenericWebService,
            Map<String, dynamic>
          >(genericWebService, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'serviceDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1WebhookServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectory, (value) => value.toMap()),
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      genericWebService: pulumi.decodeOptionalObjectInput(
        map['genericWebService'],
        GoogleCloudDialogflowCxV3beta1WebhookGenericWebService.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceDirectory: pulumi.decodeOptionalObjectInput(
        map['serviceDirectory'],
        GoogleCloudDialogflowCxV3beta1WebhookServiceDirectoryConfig.fromMap,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
