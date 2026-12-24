// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config_credential_type.dart';
import 'auth_config_state.dart';
import 'auth_config_visibility.dart';
import 'google_cloud_integrations_v1alpha_credential.dart';

/// {@template pulumi_integrations_v1alpha_auth_config_args_doc}
/// The set of arguments for AuthConfig.
/// {@endtemplate}
/// {@macro pulumi_integrations_v1alpha_auth_config_args_doc}
class const AuthConfigArgs({
  /// Certificate id for client certificate
  final pulumi.Input<String?>? certificateId,

  /// The ssl certificate encoded in PEM format. This string must include the begin header and end footer lines. For example, -----BEGIN CERTIFICATE----- MIICTTCCAbagAwIBAgIJAPT0tSKNxan/MA0GCSqGSIb3DQEBCwUAMCoxFzAVBgNV BAoTDkdvb2dsZSBURVNUSU5HMQ8wDQYDVQQDEwZ0ZXN0Q0EwHhcNMTUwMTAxMDAw MDAwWhcNMjUwMTAxMDAwMDAwWjAuMRcwFQYDVQQKEw5Hb29nbGUgVEVTVElORzET MBEGA1UEAwwKam9lQGJhbmFuYTCBnzANBgkqhkiG9w0BAQEFAAOBjQAwgYkCgYEA vDYFgMgxi5W488d9J7UpCInl0NXmZQpJDEHE4hvkaRlH7pnC71H0DLt0/3zATRP1 JzY2+eqBmbGl4/sgZKYv8UrLnNyQNUTsNx1iZAfPUflf5FwgVsai8BM0pUciq1NB xD429VFcrGZNucvFLh72RuRFIKH8WUpiK/iZNFkWhZ0CAwEAAaN3MHUwDgYDVR0P AQH/BAQDAgWgMB0GA1UdJQQWMBQGCCsGAQUFBwMBBggrBgEFBQcDAjAMBgNVHRMB Af8EAjAAMBkGA1UdDgQSBBCVgnFBCWgL/iwCqnGrhTPQMBsGA1UdIwQUMBKAEKey Um2o4k2WiEVA0ldQvNYwDQYJKoZIhvcNAQELBQADgYEAYK986R4E3L1v+Q6esBtW JrUwA9UmJRSQr0N5w3o9XzarU37/bkjOP0Fw0k/A6Vv1n3vlciYfBFaBIam1qRHr 5dMsYf4CZS6w50r7hyzqyrwDoyNxkLnd2PdcHT/sym1QmflsjEs7pejtnohO6N2H wQW6M0H7Zt8claGRla4fKkg= -----END CERTIFICATE-----
  final pulumi.Input<String?>? clientCertificateEncryptedPrivateKey,

  /// 'passphrase' should be left unset if private key is not encrypted. Note that 'passphrase' is not the password for web server, but an extra layer of security to protected private key.
  final pulumi.Input<String?>? clientCertificatePassphrase,

  /// The ssl certificate encoded in PEM format. This string must include the begin header and end footer lines. For example, -----BEGIN CERTIFICATE----- MIICTTCCAbagAwIBAgIJAPT0tSKNxan/MA0GCSqGSIb3DQEBCwUAMCoxFzAVBgNV BAoTDkdvb2dsZSBURVNUSU5HMQ8wDQYDVQQDEwZ0ZXN0Q0EwHhcNMTUwMTAxMDAw MDAwWhcNMjUwMTAxMDAwMDAwWjAuMRcwFQYDVQQKEw5Hb29nbGUgVEVTVElORzET MBEGA1UEAwwKam9lQGJhbmFuYTCBnzANBgkqhkiG9w0BAQEFAAOBjQAwgYkCgYEA vDYFgMgxi5W488d9J7UpCInl0NXmZQpJDEHE4hvkaRlH7pnC71H0DLt0/3zATRP1 JzY2+eqBmbGl4/sgZKYv8UrLnNyQNUTsNx1iZAfPUflf5FwgVsai8BM0pUciq1NB xD429VFcrGZNucvFLh72RuRFIKH8WUpiK/iZNFkWhZ0CAwEAAaN3MHUwDgYDVR0P AQH/BAQDAgWgMB0GA1UdJQQWMBQGCCsGAQUFBwMBBggrBgEFBQcDAjAMBgNVHRMB Af8EAjAAMBkGA1UdDgQSBBCVgnFBCWgL/iwCqnGrhTPQMBsGA1UdIwQUMBKAEKey Um2o4k2WiEVA0ldQvNYwDQYJKoZIhvcNAQELBQADgYEAYK986R4E3L1v+Q6esBtW JrUwA9UmJRSQr0N5w3o9XzarU37/bkjOP0Fw0k/A6Vv1n3vlciYfBFaBIam1qRHr 5dMsYf4CZS6w50r7hyzqyrwDoyNxkLnd2PdcHT/sym1QmflsjEs7pejtnohO6N2H wQW6M0H7Zt8claGRla4fKkg= -----END CERTIFICATE-----
  final pulumi.Input<String?>? clientCertificateSslCertificate,

  /// The creator's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final pulumi.Input<String?>? creatorEmail,

  /// Credential type of the encrypted credential.
  final pulumi.Input<AuthConfigCredentialType?>? credentialType,

  /// Raw auth credentials.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaCredential?>?
  decryptedCredential,

  /// A description of the auth config.
  final pulumi.Input<String?>? description,

  /// The name of the auth config.
  required final pulumi.Input<String> displayName,

  /// Auth credential encrypted by Cloud KMS. Can be decrypted as Credential with proper KMS key.
  final pulumi.Input<String?>? encryptedCredential,

  /// User can define the time to receive notification after which the auth config becomes invalid. Support up to 30 days. Support granularity in hours.
  final pulumi.Input<List<String>?>? expiryNotificationDuration,

  /// The last modifier's email address. Generated based on the End User Credentials/LOAS role of the user making the call.
  final pulumi.Input<String?>? lastModifierEmail,
  final pulumi.Input<String?>? location,

  /// Resource name of the SFDC instance projects/{project}/locations/{location}/authConfigs/{authConfig}.
  final pulumi.Input<String?>? name,

  /// User provided expiry time to override. For the example of Salesforce, username/password credentials can be valid for 6 months depending on the instance settings.
  final pulumi.Input<String?>? overrideValidTime,
  required final pulumi.Input<String> productId,
  final pulumi.Input<String?>? project,

  /// The reason / details of the current status.
  final pulumi.Input<String?>? reason,

  /// The status of the auth config.
  final pulumi.Input<AuthConfigState?>? state,

  /// The time until the auth config is valid. Empty or max value is considered the auth config won't expire.
  final pulumi.Input<String?>? validTime,

  /// The visibility of the auth config.
  final pulumi.Input<AuthConfigVisibility?>? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': ?certificateId,
      'clientCertificateEncryptedPrivateKey':
          ?clientCertificateEncryptedPrivateKey,
      'clientCertificatePassphrase': ?clientCertificatePassphrase,
      'clientCertificateSslCertificate': ?clientCertificateSslCertificate,
      'creatorEmail': ?creatorEmail,
      'credentialType':
          ?pulumi.Input.mapOptionalInputValue<AuthConfigCredentialType, String>(
            credentialType,
            (value) => value.wireValue,
          ),
      'decryptedCredential':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaCredential,
            Map<String, dynamic>
          >(decryptedCredential, (value) => value.toMap()),
      'description': ?description,
      'displayName': displayName,
      'encryptedCredential': ?encryptedCredential,
      'expiryNotificationDuration': ?expiryNotificationDuration,
      'lastModifierEmail': ?lastModifierEmail,
      'location': ?location,
      'name': ?name,
      'overrideValidTime': ?overrideValidTime,
      'productId': productId,
      'project': ?project,
      'reason': ?reason,
      'state': ?pulumi.Input.mapOptionalInputValue<AuthConfigState, String>(
        state,
        (value) => value.wireValue,
      ),
      'validTime': ?validTime,
      'visibility':
          ?pulumi.Input.mapOptionalInputValue<AuthConfigVisibility, String>(
            visibility,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      clientCertificateEncryptedPrivateKey: pulumi.decodeOptionalInput(
        map['clientCertificateEncryptedPrivateKey'],
        pulumi.decodeString,
      ),
      clientCertificatePassphrase: pulumi.decodeOptionalInput(
        map['clientCertificatePassphrase'],
        pulumi.decodeString,
      ),
      clientCertificateSslCertificate: pulumi.decodeOptionalInput(
        map['clientCertificateSslCertificate'],
        pulumi.decodeString,
      ),
      creatorEmail: pulumi.decodeOptionalInput(
        map['creatorEmail'],
        pulumi.decodeString,
      ),
      credentialType: pulumi.decodeEnumOptionalInput(
        map['credentialType'],
        AuthConfigCredentialType.fromValue,
      ),
      decryptedCredential: pulumi.decodeOptionalObjectInput(
        map['decryptedCredential'],
        GoogleCloudIntegrationsV1alphaCredential.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      encryptedCredential: pulumi.decodeOptionalInput(
        map['encryptedCredential'],
        pulumi.decodeString,
      ),
      expiryNotificationDuration: pulumi.decodeOptionalInput(
        map['expiryNotificationDuration'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastModifierEmail: pulumi.decodeOptionalInput(
        map['lastModifierEmail'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      overrideValidTime: pulumi.decodeOptionalInput(
        map['overrideValidTime'],
        pulumi.decodeString,
      ),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        AuthConfigState.fromValue,
      ),
      validTime: pulumi.decodeOptionalInput(
        map['validTime'],
        pulumi.decodeString,
      ),
      visibility: pulumi.decodeEnumOptionalInput(
        map['visibility'],
        AuthConfigVisibility.fromValue,
      ),
    );
  }
}
