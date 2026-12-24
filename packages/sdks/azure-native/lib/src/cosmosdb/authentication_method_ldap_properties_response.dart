// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_response.dart';

/// Ldap authentication method properties. This feature is in preview.
class const AuthenticationMethodLdapPropertiesResponse({
  /// Timeout for connecting to the LDAP server in miliseconds. The default is 5000 ms.
  final pulumi.Input<int?>? connectionTimeoutInMs,

  /// Distinguished name of the object to start the recursive search of users from.
  final pulumi.Input<String?>? searchBaseDistinguishedName,

  /// Template to use for searching. Defaults to (cn=%s) where %s will be replaced by the username used to login.
  final pulumi.Input<String?>? searchFilterTemplate,
  final pulumi.Input<List<CertificateResponse>?>? serverCertificates,

  /// Hostname of the LDAP server.
  final pulumi.Input<String?>? serverHostname,

  /// Port of the LDAP server.
  final pulumi.Input<int?>? serverPort,

  /// Distinguished name of the look up user account, who can look up user details on authentication.
  final pulumi.Input<String?>? serviceUserDistinguishedName,

  /// Password of the look up user.
  final pulumi.Input<String?>? serviceUserPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionTimeoutInMs': ?connectionTimeoutInMs,
      'searchBaseDistinguishedName': ?searchBaseDistinguishedName,
      'searchFilterTemplate': ?searchFilterTemplate,
      'serverCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateResponse>,
            List<Map<String, dynamic>>
          >(
            serverCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serverHostname': ?serverHostname,
      'serverPort': ?serverPort,
      'serviceUserDistinguishedName': ?serviceUserDistinguishedName,
      'serviceUserPassword': ?serviceUserPassword,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionTimeoutInMs: pulumi.decodeOptionalInput(
        map['connectionTimeoutInMs'],
        pulumi.decodeInt,
      ),
      searchBaseDistinguishedName: pulumi.decodeOptionalInput(
        map['searchBaseDistinguishedName'],
        pulumi.decodeString,
      ),
      searchFilterTemplate: pulumi.decodeOptionalInput(
        map['searchFilterTemplate'],
        pulumi.decodeString,
      ),
      serverCertificates: pulumi.decodeOptionalInput(
        map['serverCertificates'],
        (value) => pulumi.decodeObjectList(value, CertificateResponse.fromMap),
      ),
      serverHostname: pulumi.decodeOptionalInput(
        map['serverHostname'],
        pulumi.decodeString,
      ),
      serverPort: pulumi.decodeOptionalInput(
        map['serverPort'],
        pulumi.decodeInt,
      ),
      serviceUserDistinguishedName: pulumi.decodeOptionalInput(
        map['serviceUserDistinguishedName'],
        pulumi.decodeString,
      ),
      serviceUserPassword: pulumi.decodeOptionalInput(
        map['serviceUserPassword'],
        pulumi.decodeString,
      ),
    );
  }
}
