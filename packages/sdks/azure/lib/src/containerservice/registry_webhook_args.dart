// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_registry_webhook_registry_webhook_args_doc}
/// The set of arguments for RegistryWebhook.
/// {@endtemplate}
/// {@macro pulumi_containerservice_registry_webhook_registry_webhook_args_doc}
class const RegistryWebhookArgs({
  /// A list of actions that trigger the Webhook to post notifications. At least one action needs to be specified. Valid values are: `push`, `delete`, `quarantine`, `chartPush`, `chartDelete`
  required final pulumi.Input<List<String>> actions,

  /// Custom headers that will be added to the webhook notifications request.
  final pulumi.Input<Map<String, String>?>? customHeaders,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Container Registry Webhook. Only Alphanumeric characters allowed. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Name of Container registry this Webhook belongs to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group in which to create the Container Registry Webhook. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the scope of repositories that can trigger an event. For example, `foo:*` means events for all tags under repository `foo`. `foo:bar` means events for 'foo:bar' only. `foo` is equivalent to `foo:latest`. Empty means all events. Defaults to `""`.
  final pulumi.Input<String?>? scope,

  /// Specifies the service URI for the Webhook to post notifications.
  required final pulumi.Input<String> serviceUri,

  /// Specifies if this Webhook triggers notifications or not. Valid values: `enabled` and `disabled`. Default is `enabled`.
  final pulumi.Input<String?>? status,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'customHeaders': ?customHeaders,
      'location': ?location,
      'name': ?name,
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'scope': ?scope,
      'serviceUri': serviceUri,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customHeaders: pulumi.decodeOptionalInput(
        map['customHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
