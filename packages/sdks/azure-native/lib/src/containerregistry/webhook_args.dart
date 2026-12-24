// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_webhook_args_doc}
/// The set of arguments for Webhook.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_webhook_args_doc}
class const WebhookArgs({
  /// The list of actions that trigger the webhook to post notifications.
  required final pulumi.Input<List<dynamic>> actions,

  /// Custom headers that will be added to the webhook notifications.
  final pulumi.Input<Map<String, String>?>? customHeaders,

  /// The location of the webhook. This cannot be changed after the resource is created.
  final pulumi.Input<String?>? location,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The scope of repositories where the event can be triggered. For example, 'foo:*' means events for all tags under repository 'foo'. 'foo:bar' means events for 'foo:bar' only. 'foo' is equivalent to 'foo:latest'. Empty means all events.
  final pulumi.Input<String?>? scope,

  /// The service URI for the webhook to post notifications.
  required final pulumi.Input<String> serviceUri,

  /// The status of the webhook at the time the operation was called.
  final pulumi.Input<dynamic>? status,

  /// The tags for the webhook.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the webhook.
  final pulumi.Input<String?>? webhookName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'customHeaders': ?customHeaders,
      'location': ?location,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'scope': ?scope,
      'serviceUri': serviceUri,
      'status': ?status,
      'tags': ?tags,
      'webhookName': ?webhookName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      customHeaders: pulumi.decodeOptionalInput(
        map['customHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      serviceUri: pulumi.decodeInput(map['serviceUri'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webhookName: pulumi.decodeOptionalInput(
        map['webhookName'],
        pulumi.decodeString,
      ),
    );
  }
}
