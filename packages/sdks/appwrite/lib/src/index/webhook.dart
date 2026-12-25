import 'package:pulumi/pulumi.dart' as pulumi;

import 'webhook_args.dart';
import 'webhook_state.dart';

class Webhook extends pulumi.CustomResource {
  /// HTTP basic authentication password. Stored in Terraform state; prefer auth_password_wo, which is not.
  late final pulumi.Output<String?> authPassword;

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// HTTP basic authentication password, as a write-only argument. Read from the configuration during apply and never persisted. Change authPasswordWoVersion to apply a new value. Requires Terraform 1.11 or later.
  late final pulumi.Output<String?> authPasswordWo;

  /// Increment to apply a changed auth_password_wo.
  late final pulumi.Output<int?> authPasswordWoVersion;

  /// HTTP basic authentication username.
  late final pulumi.Output<String?> authUsername;

  /// The webhook creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// Whether the webhook is enabled. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// The webhook trigger events.
  late final pulumi.Output<List<String>> events;

  /// The webhook name.
  late final pulumi.Output<String> name;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Secret key for validating incoming webhooks.
  late final pulumi.Output<String> secret;

  /// Whether SSL/TLS certificate verification is enabled. Defaults to false.
  late final pulumi.Output<bool> tls;

  /// The webhook last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The webhook URL endpoint.
  late final pulumi.Output<String> url;

  /// The webhook ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> webhookId;

  /// Creates a new [Webhook].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Webhook]. {@macro pulumi_index_webhook_webhook_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Webhook(
    String name, {
    WebhookArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/webhook:Webhook',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const [
           'authPassword',
           'authPasswordWo',
           'secret',
         ],
       ) {
    authPassword = registerOutput<String?>('authPassword', isSecret: true);
    authPasswordWo = registerOutput<String?>('authPasswordWo', isSecret: true);
    authPasswordWoVersion = registerOutput<int?>('authPasswordWoVersion');
    authUsername = registerOutput<String?>('authUsername');
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    events = registerOutput<List<String>>(
      'events',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<String>('secret', isSecret: true);
    tls = registerOutput<bool>('tls');
    updatedAt = registerOutput<String>('updatedAt');
    url = registerOutput<String>('url');
    webhookId = registerOutput<String>('webhookId');
  }

  /// Gets an existing [Webhook] resource's state with the given [name] and [id].
  static Webhook get(
    String name,
    pulumi.Input<String> id, {
    WebhookState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return Webhook._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  Webhook._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/webhook:Webhook',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    authPassword = registerOutput<String?>('authPassword', isSecret: true);
    authPasswordWo = registerOutput<String?>('authPasswordWo', isSecret: true);
    authPasswordWoVersion = registerOutput<int?>('authPasswordWoVersion');
    authUsername = registerOutput<String?>('authUsername');
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    events = registerOutput<List<String>>(
      'events',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<String>('secret', isSecret: true);
    tls = registerOutput<bool>('tls');
    updatedAt = registerOutput<String>('updatedAt');
    url = registerOutput<String>('url');
    webhookId = registerOutput<String>('webhookId');
  }

  /// Creates a typed reference to an existing [Webhook] resource.
  Webhook.reference(String urn)
    : super(
        'appwrite:index/webhook:Webhook',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const [
          'authPassword',
          'authPasswordWo',
          'secret',
        ],
        isResourceReference: true,
      ) {
    authPassword = registerOutput<String?>('authPassword', isSecret: true);
    authPasswordWo = registerOutput<String?>('authPasswordWo', isSecret: true);
    authPasswordWoVersion = registerOutput<int?>('authPasswordWoVersion');
    authUsername = registerOutput<String?>('authUsername');
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    events = registerOutput<List<String>>(
      'events',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<String>('secret', isSecret: true);
    tls = registerOutput<bool>('tls');
    updatedAt = registerOutput<String>('updatedAt');
    url = registerOutput<String>('url');
    webhookId = registerOutput<String>('webhookId');
  }
}
