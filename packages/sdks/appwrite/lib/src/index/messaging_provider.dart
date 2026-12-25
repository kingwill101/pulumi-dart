import 'package:pulumi/pulumi.dart' as pulumi;

import 'messaging_provider_args.dart';
import 'messaging_provider_state.dart';

class MessagingProvider extends pulumi.CustomResource {
  /// AWS access key ID. Applies to ses type.
  late final pulumi.Output<String?> accessKey;

  /// Twilio account SID. Applies to twilio type.
  late final pulumi.Output<String?> accountSid;

  /// API key. Applies to sendgrid, mailgun, resend, vonage, telesign, textmagic types.
  late final pulumi.Output<String?> apiKey;

  /// API secret. Applies to vonage type.
  late final pulumi.Output<String?> apiSecret;

  /// APNS auth key content. Applies to apns type.
  late final pulumi.Output<String?> authKey;

  /// APNS auth key ID. Applies to apns type.
  late final pulumi.Output<String?> authKeyId;

  /// Twilio auth token. Applies to twilio type.
  late final pulumi.Output<String?> authToken;

  /// SMTP auto TLS. Applies to smtp type.
  late final pulumi.Output<bool?> autoTls;

  /// iOS bundle ID. Applies to apns type.
  late final pulumi.Output<String?> bundleId;

  /// The provider creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// Telesign customer ID. Applies to telesign type.
  late final pulumi.Output<String?> customerId;

  /// Mailgun domain. Applies to mailgun type.
  late final pulumi.Output<String?> domain;

  /// Whether the provider is enabled.
  late final pulumi.Output<bool> enabled;

  /// SMTP encryption: none, ssl, tls. Applies to smtp type.
  late final pulumi.Output<String?> encryption;

  /// Default number of seconds a message is kept for offline delivery, at most 604800 (7 days). Applies to topics with no expiry of their own; the lowest value across a project's enabled appwrite providers wins. Applies to appwrite type.
  late final pulumi.Output<int?> expiry;

  /// Sender phone number or ID. Applies to SMS providers.
  late final pulumi.Output<String?> from;

  /// Sender email address. Applies to email providers.
  late final pulumi.Output<String?> fromEmail;

  /// Sender name. Applies to email providers.
  late final pulumi.Output<String?> fromName;

  /// SMTP host. Required for smtp type.
  late final pulumi.Output<String?> host;

  /// Whether to use EU region. Applies to mailgun type.
  late final pulumi.Output<bool?> isEuRegion;

  /// The provider ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> messagingProviderId;

  /// The provider name.
  late final pulumi.Output<String> name;

  /// Password. Applies to smtp type.
  late final pulumi.Output<String?> password;

  /// SMTP port. Applies to smtp type.
  late final pulumi.Output<int?> port;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// Default MQTT QoS, 0 or 1, for topics on this provider. Unset lets each subscriber choose. Applies to appwrite type.
  late final pulumi.Output<int?> qos;

  /// AWS region, for example us-east-1. Applies to ses type.
  late final pulumi.Output<String?> region;

  /// Reply-to email address. Applies to email providers.
  late final pulumi.Output<String?> replyToEmail;

  /// Reply-to name. Applies to email providers.
  late final pulumi.Output<String?> replyToName;

  /// Use APNS sandbox environment. Applies to apns type.
  late final pulumi.Output<bool?> sandbox;

  /// AWS secret access key. Applies to ses type.
  late final pulumi.Output<String?> secretKey;

  /// Msg91 sender ID. Applies to msg91 type.
  late final pulumi.Output<String?> senderId;

  /// Firebase service account JSON. Applies to fcm type.
  late final pulumi.Output<String?> serviceAccountJson;

  /// Apple team ID. Applies to apns type.
  late final pulumi.Output<String?> teamId;

  /// Msg91 template ID. Applies to msg91 type.
  late final pulumi.Output<String?> templateId;

  /// The provider type. One of: sendgrid, mailgun, smtp, resend, ses, twilio, vonage, msg91, telesign, textmagic, apns, fcm, appwrite. The appwrite type needs Appwrite 2.3.0 or later. Changing this forces a new resource to be created.
  late final pulumi.Output<String> type;

  /// The provider last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Username. Applies to smtp and textmagic types.
  late final pulumi.Output<String?> username;

  /// Creates a new [MessagingProvider].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [MessagingProvider]. {@macro pulumi_index_messaging_provider_messaging_provider_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  MessagingProvider(
    String name, {
    MessagingProviderArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/messagingProvider:MessagingProvider',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const [
           'accessKey',
           'apiKey',
           'apiSecret',
           'authKey',
           'authToken',
           'password',
           'secretKey',
           'serviceAccountJson',
         ],
       ) {
    accessKey = registerOutput<String?>('accessKey', isSecret: true);
    accountSid = registerOutput<String?>('accountSid');
    apiKey = registerOutput<String?>('apiKey', isSecret: true);
    apiSecret = registerOutput<String?>('apiSecret', isSecret: true);
    authKey = registerOutput<String?>('authKey', isSecret: true);
    authKeyId = registerOutput<String?>('authKeyId');
    authToken = registerOutput<String?>('authToken', isSecret: true);
    autoTls = registerOutput<bool?>('autoTls');
    bundleId = registerOutput<String?>('bundleId');
    createdAt = registerOutput<String>('createdAt');
    customerId = registerOutput<String?>('customerId');
    domain = registerOutput<String?>('domain');
    enabled = registerOutput<bool>('enabled');
    encryption = registerOutput<String?>('encryption');
    expiry = registerOutput<int?>('expiry');
    from = registerOutput<String?>('from');
    fromEmail = registerOutput<String?>('fromEmail');
    fromName = registerOutput<String?>('fromName');
    host = registerOutput<String?>('host');
    isEuRegion = registerOutput<bool?>('isEuRegion');
    messagingProviderId = registerOutput<String>('messagingProviderId');
    this.name = registerOutput<String>('name');
    password = registerOutput<String?>('password', isSecret: true);
    port = registerOutput<int?>('port');
    projectId = registerOutput<String>('projectId');
    qos = registerOutput<int?>('qos');
    region = registerOutput<String?>('region');
    replyToEmail = registerOutput<String?>('replyToEmail');
    replyToName = registerOutput<String?>('replyToName');
    sandbox = registerOutput<bool?>('sandbox');
    secretKey = registerOutput<String?>('secretKey', isSecret: true);
    senderId = registerOutput<String?>('senderId');
    serviceAccountJson = registerOutput<String?>(
      'serviceAccountJson',
      isSecret: true,
    );
    teamId = registerOutput<String?>('teamId');
    templateId = registerOutput<String?>('templateId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    username = registerOutput<String?>('username');
  }

  /// Gets an existing [MessagingProvider] resource's state with the given [name] and [id].
  static MessagingProvider get(
    String name,
    pulumi.Input<String> id, {
    MessagingProviderState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return MessagingProvider._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  MessagingProvider._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/messagingProvider:MessagingProvider',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    accessKey = registerOutput<String?>('accessKey', isSecret: true);
    accountSid = registerOutput<String?>('accountSid');
    apiKey = registerOutput<String?>('apiKey', isSecret: true);
    apiSecret = registerOutput<String?>('apiSecret', isSecret: true);
    authKey = registerOutput<String?>('authKey', isSecret: true);
    authKeyId = registerOutput<String?>('authKeyId');
    authToken = registerOutput<String?>('authToken', isSecret: true);
    autoTls = registerOutput<bool?>('autoTls');
    bundleId = registerOutput<String?>('bundleId');
    createdAt = registerOutput<String>('createdAt');
    customerId = registerOutput<String?>('customerId');
    domain = registerOutput<String?>('domain');
    enabled = registerOutput<bool>('enabled');
    encryption = registerOutput<String?>('encryption');
    expiry = registerOutput<int?>('expiry');
    from = registerOutput<String?>('from');
    fromEmail = registerOutput<String?>('fromEmail');
    fromName = registerOutput<String?>('fromName');
    host = registerOutput<String?>('host');
    isEuRegion = registerOutput<bool?>('isEuRegion');
    messagingProviderId = registerOutput<String>('messagingProviderId');
    this.name = registerOutput<String>('name');
    password = registerOutput<String?>('password', isSecret: true);
    port = registerOutput<int?>('port');
    projectId = registerOutput<String>('projectId');
    qos = registerOutput<int?>('qos');
    region = registerOutput<String?>('region');
    replyToEmail = registerOutput<String?>('replyToEmail');
    replyToName = registerOutput<String?>('replyToName');
    sandbox = registerOutput<bool?>('sandbox');
    secretKey = registerOutput<String?>('secretKey', isSecret: true);
    senderId = registerOutput<String?>('senderId');
    serviceAccountJson = registerOutput<String?>(
      'serviceAccountJson',
      isSecret: true,
    );
    teamId = registerOutput<String?>('teamId');
    templateId = registerOutput<String?>('templateId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    username = registerOutput<String?>('username');
  }

  /// Creates a typed reference to an existing [MessagingProvider] resource.
  MessagingProvider.reference(String urn)
    : super(
        'appwrite:index/messagingProvider:MessagingProvider',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const [
          'accessKey',
          'apiKey',
          'apiSecret',
          'authKey',
          'authToken',
          'password',
          'secretKey',
          'serviceAccountJson',
        ],
        isResourceReference: true,
      ) {
    accessKey = registerOutput<String?>('accessKey', isSecret: true);
    accountSid = registerOutput<String?>('accountSid');
    apiKey = registerOutput<String?>('apiKey', isSecret: true);
    apiSecret = registerOutput<String?>('apiSecret', isSecret: true);
    authKey = registerOutput<String?>('authKey', isSecret: true);
    authKeyId = registerOutput<String?>('authKeyId');
    authToken = registerOutput<String?>('authToken', isSecret: true);
    autoTls = registerOutput<bool?>('autoTls');
    bundleId = registerOutput<String?>('bundleId');
    createdAt = registerOutput<String>('createdAt');
    customerId = registerOutput<String?>('customerId');
    domain = registerOutput<String?>('domain');
    enabled = registerOutput<bool>('enabled');
    encryption = registerOutput<String?>('encryption');
    expiry = registerOutput<int?>('expiry');
    from = registerOutput<String?>('from');
    fromEmail = registerOutput<String?>('fromEmail');
    fromName = registerOutput<String?>('fromName');
    host = registerOutput<String?>('host');
    isEuRegion = registerOutput<bool?>('isEuRegion');
    messagingProviderId = registerOutput<String>('messagingProviderId');
    name = registerOutput<String>('name');
    password = registerOutput<String?>('password', isSecret: true);
    port = registerOutput<int?>('port');
    projectId = registerOutput<String>('projectId');
    qos = registerOutput<int?>('qos');
    region = registerOutput<String?>('region');
    replyToEmail = registerOutput<String?>('replyToEmail');
    replyToName = registerOutput<String?>('replyToName');
    sandbox = registerOutput<bool?>('sandbox');
    secretKey = registerOutput<String?>('secretKey', isSecret: true);
    senderId = registerOutput<String?>('senderId');
    serviceAccountJson = registerOutput<String?>(
      'serviceAccountJson',
      isSecret: true,
    );
    teamId = registerOutput<String?>('teamId');
    templateId = registerOutput<String?>('templateId');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
    username = registerOutput<String?>('username');
  }
}
