import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_args.dart';
import 'google_cloud_integrations_v1alpha_credential_response.dart';

/// Creates an auth config record. Fetch corresponding credentials for specific auth types, e.g. access token for OAuth 2.0, JWT token for JWT. Encrypt the auth config with Cloud KMS and store the encrypted credentials in Spanner. Returns the encrypted auth config.
/// Auto-naming is currently not supported for this resource.
class AuthConfig extends pulumi.CustomResource {
  /// Certificate id for client certificate
  late final pulumi.Output<String> certificateId;

  /// The ssl certificate encoded in PEM format. This string must include the begin header and end footer lines. For example, -----BEGIN CERTIFICATE----- MIICTTCCAbagAwIBAgIJAPT0tSKNxan/MA0GCSqGSIb3DQEBCwUAMCoxFzAVBgNV BAoTDkdvb2dsZSBURVNUSU5HMQ8wDQYDVQQDEwZ0ZXN0Q0EwHhcNMTUwMTAxMDAw MDAwWhcNMjUwMTAxMDAwMDAwWjAuMRcwFQYDVQQKEw5Hb29nbGUgVEVTVElORzET MBEGA1UEAwwKam9lQGJhbmFuYTCBnzANBgkqhkiG9w0BAQEFAAOBjQAwgYkCgYEA vDYFgMgxi5W488d9J7UpCInl0NXmZQpJDEHE4hvkaRlH7pnC71H0DLt0/3zATRP1 JzY2+eqBmbGl4/sgZKYv8UrLnNyQNUTsNx1iZAfPUflf5FwgVsai8BM0pUciq1NB xD429VFcrGZNucvFLh72RuRFIKH8WUpiK/iZNFkWhZ0CAwEAAaN3MHUwDgYDVR0P AQH/BAQDAgWgMB0GA1UdJQQWMBQGCCsGAQUFBwMBBggrBgEFBQcDAjAMBgNVHRMB Af8EAjAAMBkGA1UdDgQSBBCVgnFBCWgL/iwCqnGrhTPQMBsGA1UdIwQUMBKAEKey Um2o4k2WiEVA0ldQvNYwDQYJKoZIhvcNAQELBQADgYEAYK986R4E3L1v+Q6esBtW JrUwA9UmJRSQr0N5w3o9XzarU37/bkjOP0Fw0k/A6Vv1n3vlciYfBFaBIam1qRHr 5dMsYf4CZS6w50r7hyzqyrwDoyNxkLnd2PdcHT/sym1QmflsjEs7pejtnohO6N2H wQW6M0H7Zt8claGRla4fKkg= -----END CERTIFICATE-----
  late final pulumi.Output<String?> clientCertificateEncryptedPrivateKey;

  /// 'passphrase' should be left unset if private key is not encrypted. Note that 'passphrase' is not the password for web server, but an extra layer of security to protected private key.
  late final pulumi.Output<String?> clientCertificatePassphrase;

  /// The ssl certificate encoded in PEM format. This string must include the begin header and end footer lines. For example, -----BEGIN CERTIFICATE----- MIICTTCCAbagAwIBAgIJAPT0tSKNxan/MA0GCSqGSIb3DQEBCwUAMCoxFzAVBgNV BAoTDkdvb2dsZSBURVNUSU5HMQ8wDQYDVQQDEwZ0ZXN0Q0EwHhcNMTUwMTAxMDAw MDAwWhcNMjUwMTAxMDAwMDAwWjAuMRcwFQYDVQQKEw5Hb29nbGUgVEVTVElORzET MBEGA1UEAwwKam9lQGJhbmFuYTCBnzANBgkqhkiG9w0BAQEFAAOBjQAwgYkCgYEA vDYFgMgxi5W488d9J7UpCInl0NXmZQpJDEHE4hvkaRlH7pnC71H0DLt0/3zATRP1 JzY2+eqBmbGl4/sgZKYv8UrLnNyQNUTsNx1iZAfPUflf5FwgVsai8BM0pUciq1NB xD429VFcrGZNucvFLh72RuRFIKH8WUpiK/iZNFkWhZ0CAwEAAaN3MHUwDgYDVR0P AQH/BAQDAgWgMB0GA1UdJQQWMBQGCCsGAQUFBwMBBggrBgEFBQcDAjAMBgNVHRMB Af8EAjAAMBkGA1UdDgQSBBCVgnFBCWgL/iwCqnGrhTPQMBsGA1UdIwQUMBKAEKey Um2o4k2WiEVA0ldQvNYwDQYJKoZIhvcNAQELBQADgYEAYK986R4E3L1v+Q6esBtW JrUwA9UmJRSQr0N5w3o9XzarU37/bkjOP0Fw0k/A6Vv1n3vlciYfBFaBIam1qRHr 5dMsYf4CZS6w50r7hyzqyrwDoyNxkLnd2PdcHT/sym1QmflsjEs7pejtnohO6N2H wQW6M0H7Zt8claGRla4fKkg= -----END CERTIFICATE-----
  late final pulumi.Output<String?> clientCertificateSslCertificate;

  /// The timestamp when the auth config is created.
  late final pulumi.Output<String> createTime;

  /// The creator's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  late final pulumi.Output<String> creatorEmail;

  /// Credential type of the encrypted credential.
  late final pulumi.Output<String> credentialType;

  /// Raw auth credentials.
  late final pulumi.Output<GoogleCloudIntegrationsV1alphaCredentialResponse>
  decryptedCredential;

  /// A description of the auth config.
  late final pulumi.Output<String> description;

  /// The name of the auth config.
  late final pulumi.Output<String> displayName;

  /// Auth credential encrypted by Cloud KMS. Can be decrypted as Credential with proper KMS key.
  late final pulumi.Output<String> encryptedCredential;

  /// User can define the time to receive notification after which the auth config becomes invalid. Support up to 30 days. Support granularity in hours.
  late final pulumi.Output<List<String>> expiryNotificationDuration;

  /// The last modifier's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  late final pulumi.Output<String> lastModifierEmail;
  late final pulumi.Output<String> location;

  /// Resource name of the SFDC instance projects/{project}/locations/{location}/authConfigs/{authConfig}.
  late final pulumi.Output<String> name;

  /// User provided expiry time to override. For the example of Salesforce, username/password credentials can be valid for 6 months depending on the instance settings.
  late final pulumi.Output<String> overrideValidTime;
  late final pulumi.Output<String> productId;
  late final pulumi.Output<String> project;

  /// The reason / details of the current status.
  late final pulumi.Output<String> reason;

  /// The status of the auth config.
  late final pulumi.Output<String> state;

  /// The timestamp when the auth config is modified.
  late final pulumi.Output<String> updateTime;

  /// The time until the auth config is valid. Empty or max value is considered the auth config won't expire.
  late final pulumi.Output<String> validTime;

  /// The visibility of the auth config.
  late final pulumi.Output<String> visibility;

  /// Creates a new [AuthConfig].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [AuthConfig]. {@macro pulumi_integrations_v1alpha_auth_config_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  AuthConfig(
    String name, {
    AuthConfigArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:integrations/v1alpha:AuthConfig',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: ['location', 'productId', 'project'],
         ).merge(options),
       ) {
    certificateId = registerOutput<String>('certificateId');
    clientCertificateEncryptedPrivateKey = registerOutput<String?>(
      'clientCertificateEncryptedPrivateKey',
    );
    clientCertificatePassphrase = registerOutput<String?>(
      'clientCertificatePassphrase',
    );
    clientCertificateSslCertificate = registerOutput<String?>(
      'clientCertificateSslCertificate',
    );
    createTime = registerOutput<String>('createTime');
    creatorEmail = registerOutput<String>('creatorEmail');
    credentialType = registerOutput<String>('credentialType');
    decryptedCredential =
        registerOutput<GoogleCloudIntegrationsV1alphaCredentialResponse>(
          'decryptedCredential',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudIntegrationsV1alphaCredentialResponse.fromMap,
          ),
        );
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    encryptedCredential = registerOutput<String>('encryptedCredential');
    expiryNotificationDuration = registerOutput<List<String>>(
      'expiryNotificationDuration',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    lastModifierEmail = registerOutput<String>('lastModifierEmail');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    overrideValidTime = registerOutput<String>('overrideValidTime');
    productId = registerOutput<String>('productId');
    project = registerOutput<String>('project');
    reason = registerOutput<String>('reason');
    state = registerOutput<String>('state');
    updateTime = registerOutput<String>('updateTime');
    validTime = registerOutput<String>('validTime');
    visibility = registerOutput<String>('visibility');
  }

  /// Creates a typed reference to an existing [AuthConfig] resource.
  AuthConfig.reference(String urn)
    : super(
        'google-native:integrations/v1alpha:AuthConfig',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    certificateId = registerOutput<String>('certificateId');
    clientCertificateEncryptedPrivateKey = registerOutput<String?>(
      'clientCertificateEncryptedPrivateKey',
    );
    clientCertificatePassphrase = registerOutput<String?>(
      'clientCertificatePassphrase',
    );
    clientCertificateSslCertificate = registerOutput<String?>(
      'clientCertificateSslCertificate',
    );
    createTime = registerOutput<String>('createTime');
    creatorEmail = registerOutput<String>('creatorEmail');
    credentialType = registerOutput<String>('credentialType');
    decryptedCredential =
        registerOutput<GoogleCloudIntegrationsV1alphaCredentialResponse>(
          'decryptedCredential',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudIntegrationsV1alphaCredentialResponse.fromMap,
          ),
        );
    description = registerOutput<String>('description');
    displayName = registerOutput<String>('displayName');
    encryptedCredential = registerOutput<String>('encryptedCredential');
    expiryNotificationDuration = registerOutput<List<String>>(
      'expiryNotificationDuration',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    lastModifierEmail = registerOutput<String>('lastModifierEmail');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    overrideValidTime = registerOutput<String>('overrideValidTime');
    productId = registerOutput<String>('productId');
    project = registerOutput<String>('project');
    reason = registerOutput<String>('reason');
    state = registerOutput<String>('state');
    updateTime = registerOutput<String>('updateTime');
    validTime = registerOutput<String>('validTime');
    visibility = registerOutput<String>('visibility');
  }
}
