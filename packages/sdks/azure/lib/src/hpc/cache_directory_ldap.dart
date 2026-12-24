// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cache_directory_ldap_bind.dart';

class const CacheDirectoryLdap({
  /// The base distinguished name (DN) for the LDAP domain.
  required final pulumi.Input<String> baseDn,

  /// A `bind` block as defined above.
  final pulumi.Input<CacheDirectoryLdapBind?>? bind,

  /// The URI of the CA certificate to validate the LDAP secure connection.
  final pulumi.Input<String?>? certificateValidationUri,

  /// Whether the certificate should be automatically downloaded. This can be set to `true` only when `certificateValidationUri` is provided.
  final pulumi.Input<bool?>? downloadCertificateAutomatically,

  /// Whether the LDAP connection should be encrypted?
  final pulumi.Input<bool?>? encrypted,

  /// The FQDN or IP address of the LDAP server.
  required final pulumi.Input<String> server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseDn': baseDn,
      'bind':
          ?pulumi.Input.mapOptionalInputValue<
            CacheDirectoryLdapBind,
            Map<String, dynamic>
          >(bind, (value) => value.toMap()),
      'certificateValidationUri': ?certificateValidationUri,
      'downloadCertificateAutomatically': ?downloadCertificateAutomatically,
      'encrypted': ?encrypted,
      'server': server,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseDn: pulumi.decodeInput(map['baseDn'], pulumi.decodeString),
      bind: pulumi.decodeOptionalObjectInput(
        map['bind'],
        CacheDirectoryLdapBind.fromMap,
      ),
      certificateValidationUri: pulumi.decodeOptionalInput(
        map['certificateValidationUri'],
        pulumi.decodeString,
      ),
      downloadCertificateAutomatically: pulumi.decodeOptionalInput(
        map['downloadCertificateAutomatically'],
        pulumi.decodeBool,
      ),
      encrypted: pulumi.decodeOptionalInput(
        map['encrypted'],
        pulumi.decodeBool,
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
    );
  }
}
