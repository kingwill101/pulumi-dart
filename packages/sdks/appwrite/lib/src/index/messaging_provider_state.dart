import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MessagingProvider resources.
class const MessagingProviderState({
  /// AWS access key ID. Applies to ses type.
  final pulumi.Input<String?>? accessKey,

  /// Twilio account SID. Applies to twilio type.
  final pulumi.Input<String?>? accountSid,

  /// API key. Applies to sendgrid, mailgun, resend, vonage, telesign, textmagic types.
  final pulumi.Input<String?>? apiKey,

  /// API secret. Applies to vonage type.
  final pulumi.Input<String?>? apiSecret,

  /// APNS auth key content. Applies to apns type.
  final pulumi.Input<String?>? authKey,

  /// APNS auth key ID. Applies to apns type.
  final pulumi.Input<String?>? authKeyId,

  /// Twilio auth token. Applies to twilio type.
  final pulumi.Input<String?>? authToken,

  /// SMTP auto TLS. Applies to smtp type.
  final pulumi.Input<bool?>? autoTls,

  /// iOS bundle ID. Applies to apns type.
  final pulumi.Input<String?>? bundleId,

  /// The provider creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// Telesign customer ID. Applies to telesign type.
  final pulumi.Input<String?>? customerId,

  /// Mailgun domain. Applies to mailgun type.
  final pulumi.Input<String?>? domain,

  /// Whether the provider is enabled.
  final pulumi.Input<bool?>? enabled,

  /// SMTP encryption: none, ssl, tls. Applies to smtp type.
  final pulumi.Input<String?>? encryption,

  /// Default number of seconds a message is kept for offline delivery, at most 604800 (7 days). Applies to topics with no expiry of their own; the lowest value across a project's enabled appwrite providers wins. Applies to appwrite type.
  final pulumi.Input<int?>? expiry,

  /// Sender phone number or ID. Applies to SMS providers.
  final pulumi.Input<String?>? from,

  /// Sender email address. Applies to email providers.
  final pulumi.Input<String?>? fromEmail,

  /// Sender name. Applies to email providers.
  final pulumi.Input<String?>? fromName,

  /// SMTP host. Required for smtp type.
  final pulumi.Input<String?>? host,

  /// Whether to use EU region. Applies to mailgun type.
  final pulumi.Input<bool?>? isEuRegion,

  /// The provider ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? messagingProviderId,

  /// The provider name.
  final pulumi.Input<String?>? name,

  /// Password. Applies to smtp type.
  final pulumi.Input<String?>? password,

  /// SMTP port. Applies to smtp type.
  final pulumi.Input<int?>? port,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// Default MQTT QoS, 0 or 1, for topics on this provider. Unset lets each subscriber choose. Applies to appwrite type.
  final pulumi.Input<int?>? qos,

  /// AWS region, for example us-east-1. Applies to ses type.
  final pulumi.Input<String?>? region,

  /// Reply-to email address. Applies to email providers.
  final pulumi.Input<String?>? replyToEmail,

  /// Reply-to name. Applies to email providers.
  final pulumi.Input<String?>? replyToName,

  /// Use APNS sandbox environment. Applies to apns type.
  final pulumi.Input<bool?>? sandbox,

  /// AWS secret access key. Applies to ses type.
  final pulumi.Input<String?>? secretKey,

  /// Msg91 sender ID. Applies to msg91 type.
  final pulumi.Input<String?>? senderId,

  /// Firebase service account JSON. Applies to fcm type.
  final pulumi.Input<String?>? serviceAccountJson,

  /// Apple team ID. Applies to apns type.
  final pulumi.Input<String?>? teamId,

  /// Msg91 template ID. Applies to msg91 type.
  final pulumi.Input<String?>? templateId,

  /// The provider type. One of: sendgrid, mailgun, smtp, resend, ses, twilio, vonage, msg91, telesign, textmagic, apns, fcm, appwrite. The appwrite type needs Appwrite 2.3.0 or later. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,

  /// The provider last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,

  /// Username. Applies to smtp and textmagic types.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'accountSid': ?accountSid,
      'apiKey': ?apiKey,
      'apiSecret': ?apiSecret,
      'authKey': ?authKey,
      'authKeyId': ?authKeyId,
      'authToken': ?authToken,
      'autoTls': ?autoTls,
      'bundleId': ?bundleId,
      'createdAt': ?createdAt,
      'customerId': ?customerId,
      'domain': ?domain,
      'enabled': ?enabled,
      'encryption': ?encryption,
      'expiry': ?expiry,
      'from': ?from,
      'fromEmail': ?fromEmail,
      'fromName': ?fromName,
      'host': ?host,
      'isEuRegion': ?isEuRegion,
      'messagingProviderId': ?messagingProviderId,
      'name': ?name,
      'password': ?password,
      'port': ?port,
      'projectId': ?projectId,
      'qos': ?qos,
      'region': ?region,
      'replyToEmail': ?replyToEmail,
      'replyToName': ?replyToName,
      'sandbox': ?sandbox,
      'secretKey': ?secretKey,
      'senderId': ?senderId,
      'serviceAccountJson': ?serviceAccountJson,
      'teamId': ?teamId,
      'templateId': ?templateId,
      'type': ?type,
      'updatedAt': ?updatedAt,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptionalInput(
        map['accessKey'],
        pulumi.decodeString,
      ),
      accountSid: pulumi.decodeOptionalInput(
        map['accountSid'],
        pulumi.decodeString,
      ),
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      apiSecret: pulumi.decodeOptionalInput(
        map['apiSecret'],
        pulumi.decodeString,
      ),
      authKey: pulumi.decodeOptionalInput(map['authKey'], pulumi.decodeString),
      authKeyId: pulumi.decodeOptionalInput(
        map['authKeyId'],
        pulumi.decodeString,
      ),
      authToken: pulumi.decodeOptionalInput(
        map['authToken'],
        pulumi.decodeString,
      ),
      autoTls: pulumi.decodeOptionalInput(map['autoTls'], pulumi.decodeBool),
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      customerId: pulumi.decodeOptionalInput(
        map['customerId'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      encryption: pulumi.decodeOptionalInput(
        map['encryption'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeOptionalInput(map['expiry'], pulumi.decodeInt),
      from: pulumi.decodeOptionalInput(map['from'], pulumi.decodeString),
      fromEmail: pulumi.decodeOptionalInput(
        map['fromEmail'],
        pulumi.decodeString,
      ),
      fromName: pulumi.decodeOptionalInput(
        map['fromName'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      isEuRegion: pulumi.decodeOptionalInput(
        map['isEuRegion'],
        pulumi.decodeBool,
      ),
      messagingProviderId: pulumi.decodeOptionalInput(
        map['messagingProviderId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      qos: pulumi.decodeOptionalInput(map['qos'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replyToEmail: pulumi.decodeOptionalInput(
        map['replyToEmail'],
        pulumi.decodeString,
      ),
      replyToName: pulumi.decodeOptionalInput(
        map['replyToName'],
        pulumi.decodeString,
      ),
      sandbox: pulumi.decodeOptionalInput(map['sandbox'], pulumi.decodeBool),
      secretKey: pulumi.decodeOptionalInput(
        map['secretKey'],
        pulumi.decodeString,
      ),
      senderId: pulumi.decodeOptionalInput(
        map['senderId'],
        pulumi.decodeString,
      ),
      serviceAccountJson: pulumi.decodeOptionalInput(
        map['serviceAccountJson'],
        pulumi.decodeString,
      ),
      teamId: pulumi.decodeOptionalInput(map['teamId'], pulumi.decodeString),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
