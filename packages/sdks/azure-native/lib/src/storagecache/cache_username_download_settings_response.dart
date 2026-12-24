// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_username_download_settings_response_credentials.dart';

/// Settings for Extended Groups username and group download.
class CacheUsernameDownloadSettingsResponse {
  /// Determines if the certificate should be automatically downloaded. This applies to 'caCertificateURI' only if 'requireValidCertificate' is true.
  final pulumi.Input<bool?>? autoDownloadCertificate;

  /// The URI of the CA certificate to validate the LDAP secure connection. This field must be populated when 'requireValidCertificate' is set to true.
  final pulumi.Input<String?>? caCertificateURI;

  /// When present, these are the credentials for the secure LDAP connection.
  final pulumi.Input<CacheUsernameDownloadSettingsResponseCredentials?>?
  credentials;

  /// Whether or not the LDAP connection should be encrypted.
  final pulumi.Input<bool?>? encryptLdapConnection;

  /// Whether or not Extended Groups is enabled.
  final pulumi.Input<bool?>? extendedGroups;

  /// The URI of the file containing group information (in /etc/group file format). This field must be populated when 'usernameSource' is set to 'File'.
  final pulumi.Input<String?>? groupFileURI;

  /// The base distinguished name for the LDAP domain.
  final pulumi.Input<String?>? ldapBaseDN;

  /// The fully qualified domain name or IP address of the LDAP server to use.
  final pulumi.Input<String?>? ldapServer;

  /// Determines if the certificates must be validated by a certificate authority. When true, caCertificateURI must be provided.
  final pulumi.Input<bool?>? requireValidCertificate;

  /// The URI of the file containing user information (in /etc/passwd file format). This field must be populated when 'usernameSource' is set to 'File'.
  final pulumi.Input<String?>? userFileURI;

  /// Indicates whether or not the HPC Cache has performed the username download successfully.
  final pulumi.Input<String> usernameDownloaded;

  /// This setting determines how the cache gets username and group names for clients.
  final pulumi.Input<String?>? usernameSource;

  /// Creates a new [CacheUsernameDownloadSettingsResponse].
  /// [autoDownloadCertificate] Determines if the certificate should be automatically downloaded. This applies to 'caCertificateURI' only if 'requireValidCertificate' is true.
  /// [caCertificateURI] The URI of the CA certificate to validate the LDAP secure connection. This field must be populated when 'requireValidCertificate' is set to true.
  /// [credentials] When present, these are the credentials for the secure LDAP connection.
  /// [encryptLdapConnection] Whether or not the LDAP connection should be encrypted.
  /// [extendedGroups] Whether or not Extended Groups is enabled.
  /// [groupFileURI] The URI of the file containing group information (in /etc/group file format). This field must be populated when 'usernameSource' is set to 'File'.
  /// [ldapBaseDN] The base distinguished name for the LDAP domain.
  /// [ldapServer] The fully qualified domain name or IP address of the LDAP server to use.
  /// [requireValidCertificate] Determines if the certificates must be validated by a certificate authority. When true, caCertificateURI must be provided.
  /// [userFileURI] The URI of the file containing user information (in /etc/passwd file format). This field must be populated when 'usernameSource' is set to 'File'.
  /// [usernameDownloaded] Indicates whether or not the HPC Cache has performed the username download successfully.
  /// [usernameSource] This setting determines how the cache gets username and group names for clients.
  new({
    pulumi.Input<bool?>? autoDownloadCertificate,
    this.caCertificateURI,
    this.credentials,
    pulumi.Input<bool?>? encryptLdapConnection,
    this.extendedGroups,
    this.groupFileURI,
    this.ldapBaseDN,
    this.ldapServer,
    pulumi.Input<bool?>? requireValidCertificate,
    this.userFileURI,
    required this.usernameDownloaded,
    pulumi.Input<String?>? usernameSource,
  }) : autoDownloadCertificate =
           autoDownloadCertificate ?? pulumi.Input.fromValue(false),
       encryptLdapConnection =
           encryptLdapConnection ?? pulumi.Input.fromValue(false),
       requireValidCertificate =
           requireValidCertificate ?? pulumi.Input.fromValue(false),
       usernameSource = usernameSource ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDownloadCertificate': ?autoDownloadCertificate,
      'caCertificateURI': ?caCertificateURI,
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            CacheUsernameDownloadSettingsResponseCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'encryptLdapConnection': ?encryptLdapConnection,
      'extendedGroups': ?extendedGroups,
      'groupFileURI': ?groupFileURI,
      'ldapBaseDN': ?ldapBaseDN,
      'ldapServer': ?ldapServer,
      'requireValidCertificate': ?requireValidCertificate,
      'userFileURI': ?userFileURI,
      'usernameDownloaded': usernameDownloaded,
      'usernameSource': ?usernameSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDownloadCertificate: pulumi.decodeOptionalInput(
        map['autoDownloadCertificate'],
        pulumi.decodeBool,
      ),
      caCertificateURI: pulumi.decodeOptionalInput(
        map['caCertificateURI'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        CacheUsernameDownloadSettingsResponseCredentials.fromMap,
      ),
      encryptLdapConnection: pulumi.decodeOptionalInput(
        map['encryptLdapConnection'],
        pulumi.decodeBool,
      ),
      extendedGroups: pulumi.decodeOptionalInput(
        map['extendedGroups'],
        pulumi.decodeBool,
      ),
      groupFileURI: pulumi.decodeOptionalInput(
        map['groupFileURI'],
        pulumi.decodeString,
      ),
      ldapBaseDN: pulumi.decodeOptionalInput(
        map['ldapBaseDN'],
        pulumi.decodeString,
      ),
      ldapServer: pulumi.decodeOptionalInput(
        map['ldapServer'],
        pulumi.decodeString,
      ),
      requireValidCertificate: pulumi.decodeOptionalInput(
        map['requireValidCertificate'],
        pulumi.decodeBool,
      ),
      userFileURI: pulumi.decodeOptionalInput(
        map['userFileURI'],
        pulumi.decodeString,
      ),
      usernameDownloaded: pulumi.decodeInput(
        map['usernameDownloaded'],
        pulumi.decodeString,
      ),
      usernameSource: pulumi.decodeOptionalInput(
        map['usernameSource'],
        pulumi.decodeString,
      ),
    );
  }
}
