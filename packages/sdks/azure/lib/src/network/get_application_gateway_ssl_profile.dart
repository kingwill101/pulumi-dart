// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_gateway_ssl_profile_ssl_policy.dart';

class const GetApplicationGatewaySslProfile({
  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// The name of this Application Gateway.
  required final pulumi.Input<String> name,

  /// a `sslPolicy` block as defined below.
  required final pulumi.Input<List<GetApplicationGatewaySslProfileSslPolicy>>
  sslPolicies,

  /// The name of the Trusted Client Certificate that will be used to authenticate requests from clients.
  required final pulumi.Input<List<String>> trustedClientCertificateNames,
  required final pulumi.Input<bool> verifyClientCertificateIssuerDn,

  /// The method used to check client certificate revocation status.
  required final pulumi.Input<String> verifyClientCertificateRevocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'sslPolicies':
          pulumi.Input.mapInputValue<
            List<GetApplicationGatewaySslProfileSslPolicy>,
            List<Map<String, dynamic>>
          >(
            sslPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationGatewaySslProfileSslPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trustedClientCertificateNames': trustedClientCertificateNames,
      'verifyClientCertificateIssuerDn': verifyClientCertificateIssuerDn,
      'verifyClientCertificateRevocation': verifyClientCertificateRevocation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sslPolicies: pulumi.decodeInput(
        map['sslPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationGatewaySslProfileSslPolicy.fromMap,
        ),
      ),
      trustedClientCertificateNames: pulumi.decodeInput(
        map['trustedClientCertificateNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verifyClientCertificateIssuerDn: pulumi.decodeInput(
        map['verifyClientCertificateIssuerDn'],
        pulumi.decodeBool,
      ),
      verifyClientCertificateRevocation: pulumi.decodeInput(
        map['verifyClientCertificateRevocation'],
        pulumi.decodeString,
      ),
    );
  }
}
