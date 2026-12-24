// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'webhook_filters.dart';
import 'webhook_format.dart';
import 'webhook_group.dart';

/// {@template pulumi_index_webhook_args_doc}
/// The set of arguments for Webhook.
/// {@endtemplate}
/// {@macro pulumi_index_webhook_args_doc}
class WebhookArgs {
  /// Indicates whether this webhook is enabled or not.
  final pulumi.Input<bool> active;

  /// The friendly name displayed in the Pulumi Cloud, up to 100 bytes. If omitted, Pulumi generates a name from the resource's logical name plus a random suffix, or follows the stack's [autonaming configuration](https://www.pulumi.com/docs/iac/concepts/resources/names/#autonaming).
  final pulumi.Input<String?>? displayName;

  /// Name of the environment. Only specified if this is an environment webhook.
  final pulumi.Input<String?>? environmentName;

  /// Optional set of filters to apply to the webhook. See [webhook docs](https://www.pulumi.com/docs/deployments/concepts/webhooks/#event-filtering) for more information.
  final pulumi.Input<List<WebhookFilters>?>? filters;

  /// Format of the webhook payload. Can be either `raw`, `slack`, `ms_teams` or `pulumi_deployments`. Defaults to `raw`.
  final pulumi.Input<WebhookFormat?>? format;

  /// Optional set of filter groups to apply to the webhook. See [webhook docs](https://www.pulumi.com/docs/deployments/concepts/webhooks/#event-filtering) for more information.
  final pulumi.Input<List<WebhookGroup>?>? groups;

  /// Name of the organization.
  final pulumi.Input<String> organizationName;

  /// URL to send request to.
  final pulumi.Input<String> payloadUrl;

  /// Name of the project. Only specified if this is a stack or environment webhook.
  final pulumi.Input<String?>? projectName;

  /// Optional. secret used as the HMAC key. See [webhook docs](https://www.pulumi.com/docs/deployments/concepts/webhooks/#headers) for more information.
  final pulumi.Input<String?>? secret;

  /// Name of the stack. Only needed if this is a stack webhook.
  final pulumi.Input<String?>? stackName;

  /// Creates a new [WebhookArgs].
  /// [active] Indicates whether this webhook is enabled or not.
  /// [displayName] The friendly name displayed in the Pulumi Cloud, up to 100 bytes. If omitted, Pulumi generates a name from the resource's logical name plus a random suffix, or follows the stack's [autonaming configuration](https://www.pulumi.com/docs/iac/concepts/resources/names/#autonaming).
  /// [environmentName] Name of the environment. Only specified if this is an environment webhook.
  /// [filters] Optional set of filters to apply to the webhook. See [webhook docs](https://www.pulumi.com/docs/deployments/concepts/webhooks/#event-filtering) for more information.
  /// [format] Format of the webhook payload. Can be either `raw`, `slack`, `ms_teams` or `pulumi_deployments`. Defaults to `raw`.
  /// [groups] Optional set of filter groups to apply to the webhook. See [webhook docs](https://www.pulumi.com/docs/deployments/concepts/webhooks/#event-filtering) for more information.
  /// [organizationName] Name of the organization.
  /// [payloadUrl] URL to send request to.
  /// [projectName] Name of the project. Only specified if this is a stack or environment webhook.
  /// [secret] Optional. secret used as the HMAC key. See [webhook docs](https://www.pulumi.com/docs/deployments/concepts/webhooks/#headers) for more information.
  /// [stackName] Name of the stack. Only needed if this is a stack webhook.
  new({
    required this.active,
    this.displayName,
    this.environmentName,
    this.filters,
    pulumi.Input<WebhookFormat?>? format,
    this.groups,
    required this.organizationName,
    required this.payloadUrl,
    this.projectName,
    this.secret,
    this.stackName,
  }) : format =
           format ?? pulumi.Input.fromValue(WebhookFormat.fromValue('raw'));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': active,
      'displayName': ?displayName,
      'environmentName': ?environmentName,
      'filters':
          ?pulumi
              .Input.mapOptionalInputValue<List<WebhookFilters>, List<String>>(
            filters,
            (value) => pulumi.Input.encodeList<WebhookFilters, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'format': ?pulumi.Input.mapOptionalInputValue<WebhookFormat, String>(
        format,
        (value) => value.wireValue,
      ),
      'groups':
          ?pulumi.Input.mapOptionalInputValue<List<WebhookGroup>, List<String>>(
            groups,
            (value) => pulumi.Input.encodeList<WebhookGroup, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'organizationName': organizationName,
      'payloadUrl': payloadUrl,
      'projectName': ?projectName,
      'secret': ?secret,
      'stackName': ?stackName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeInput(map['active'], pulumi.decodeBool),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeOptionalInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeEnumList(value, WebhookFilters.fromValue),
      ),
      format: pulumi.decodeEnumOptionalInput(
        map['format'],
        WebhookFormat.fromValue,
      ),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeEnumList(value, WebhookGroup.fromValue),
      ),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
      payloadUrl: pulumi.decodeInput(map['payloadUrl'], pulumi.decodeString),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      stackName: pulumi.decodeOptionalInput(
        map['stackName'],
        pulumi.decodeString,
      ),
    );
  }
}
