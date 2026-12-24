// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_ssl_profile_ssl_policy.dart';

class const ApplicationGatewaySslProfile({
  /// The ID of the Rewrite Rule Set
  final pulumi.Input<String?>? id,

  /// The name of the SSL Profile that is unique within this Application Gateway.
  required final pulumi.Input<String> name,

  /// a `sslPolicy` block as defined below.
  final pulumi.Input<ApplicationGatewaySslProfileSslPolicy?>? sslPolicy,

  /// The name of the Trusted Client Certificate that will be used to authenticate requests from clients.
  final pulumi.Input<List<String>?>? trustedClientCertificateNames,
  final pulumi.Input<bool?>? verifyClientCertIssuerDn,

  /// Should client certificate issuer DN be verified? Defaults to `false`.
  final pulumi.Input<bool?>? verifyClientCertificateIssuerDn,

  /// Specify the method to check client certificate revocation status. Possible value is `OCSP`.
  final pulumi.Input<String?>? verifyClientCertificateRevocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': name,
      'sslPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewaySslProfileSslPolicy,
            Map<String, dynamic>
          >(sslPolicy, (value) => value.toMap()),
      'trustedClientCertificateNames': ?trustedClientCertificateNames,
      'verifyClientCertIssuerDn': ?verifyClientCertIssuerDn,
      'verifyClientCertificateIssuerDn': ?verifyClientCertificateIssuerDn,
      'verifyClientCertificateRevocation': ?verifyClientCertificateRevocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sslPolicy: pulumi.decodeOptionalObjectInput(
        map['sslPolicy'],
        ApplicationGatewaySslProfileSslPolicy.fromMap,
      ),
      trustedClientCertificateNames: pulumi.decodeOptionalInput(
        map['trustedClientCertificateNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verifyClientCertIssuerDn: pulumi.decodeOptionalInput(
        map['verifyClientCertIssuerDn'],
        pulumi.decodeBool,
      ),
      verifyClientCertificateIssuerDn: pulumi.decodeOptionalInput(
        map['verifyClientCertificateIssuerDn'],
        pulumi.decodeBool,
      ),
      verifyClientCertificateRevocation: pulumi.decodeOptionalInput(
        map['verifyClientCertificateRevocation'],
        pulumi.decodeString,
      ),
    );
  }
}
