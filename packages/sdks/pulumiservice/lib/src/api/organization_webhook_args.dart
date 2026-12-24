// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_organization_webhook_args_doc}
/// The set of arguments for OrganizationWebhook.
/// {@endtemplate}
/// {@macro pulumi_api_organization_webhook_args_doc}
class const OrganizationWebhookArgs({
  /// Whether the webhook is active and will receive deliveries.
  required final pulumi.Input<bool> active,

  /// The human-readable display name shown in the UI.
  required final pulumi.Input<String> displayName,

  /// The environment name. Set when the webhook is scoped to a specific environment.
  final pulumi.Input<String?>? envName,

  /// Specific event types this webhook subscribes to. If empty, all events are delivered.
  final pulumi.Input<List<String>?>? filters,

  /// The format of the webhook payload (e.g., 'raw', 'slack', 'ms_teams').
  final pulumi.Input<String?>? format,

  /// Event groups this webhook subscribes to (e.g., 'stacks', 'deployments').
  final pulumi.Input<List<String>?>? groups,

  /// The unique identifier name for the webhook within its scope. Optional on creation; if omitted, the service generates a short random name. Always populated in responses. Up to 32 characters of letters, numbers, hyphens, underscores, and periods. On update, the name comes from the URL and this field is ignored.
  final pulumi.Input<String?>? name,

  /// The organization that owns this webhook.
  required final pulumi.Input<String> organizationName,

  /// The URL to which webhook payloads are delivered.
  required final pulumi.Input<String> payloadUrl,

  /// The project name. Set when the webhook is scoped to a specific stack.
  final pulumi.Input<String?>? projectName,

  /// Secret will be omitted when returned from the service.
  final pulumi.Input<String?>? secret,

  /// The stack name. Set when the webhook is scoped to a specific stack.
  final pulumi.Input<String?>? stackName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': active,
      'displayName': displayName,
      'envName': ?envName,
      'filters': ?filters,
      'format': ?format,
      'groups': ?groups,
      'name': ?name,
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
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      envName: pulumi.decodeOptionalInput(map['envName'], pulumi.decodeString),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
