import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Webhook resources.
class const WebhookState({
  /// HTTP basic authentication password. Stored in Terraform state; prefer auth_password_wo, which is not.
  final pulumi.Input<String?>? authPassword,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// HTTP basic authentication password, as a write-only argument. Read from the configuration during apply and never persisted. Change authPasswordWoVersion to apply a new value. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? authPasswordWo,

  /// Increment to apply a changed auth_password_wo.
  final pulumi.Input<int?>? authPasswordWoVersion,

  /// HTTP basic authentication username.
  final pulumi.Input<String?>? authUsername,

  /// The webhook creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// Whether the webhook is enabled. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The webhook trigger events.
  final pulumi.Input<List<String>?>? events,

  /// The webhook name.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Secret key for validating incoming webhooks.
  final pulumi.Input<String?>? secret,

  /// Whether SSL/TLS certificate verification is enabled. Defaults to false.
  final pulumi.Input<bool?>? tls,

  /// The webhook last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// The webhook URL endpoint.
  final pulumi.Input<String?>? url,

  /// The webhook ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? webhookId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authPassword': ?authPassword,
      'authPasswordWo': ?authPasswordWo,
      'authPasswordWoVersion': ?authPasswordWoVersion,
      'authUsername': ?authUsername,
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'events': ?events,
      'name': ?name,
      'projectId': ?projectId,
      'secret': ?secret,
      'tls': ?tls,
      'updatedAt': ?updatedAt,
      'url': ?url,
      'webhookId': ?webhookId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authPassword: pulumi.decodeOptionalInput(
        map['authPassword'],
        pulumi.decodeString,
      ),
      authPasswordWo: pulumi.decodeOptionalInput(
        map['authPasswordWo'],
        pulumi.decodeString,
      ),
      authPasswordWoVersion: pulumi.decodeOptionalInput(
        map['authPasswordWoVersion'],
        pulumi.decodeInt,
      ),
      authUsername: pulumi.decodeOptionalInput(
        map['authUsername'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      tls: pulumi.decodeOptionalInput(map['tls'], pulumi.decodeBool),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      webhookId: pulumi.decodeOptionalInput(
        map['webhookId'],
        pulumi.decodeString,
      ),
    );
  }
}
