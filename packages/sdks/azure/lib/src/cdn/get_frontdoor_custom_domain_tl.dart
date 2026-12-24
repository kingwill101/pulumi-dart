// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_custom_domain_tl_cipher_suite.dart';

class const GetFrontdoorCustomDomainTl({
  /// The Resource ID of the Front Door Secret.
  required final pulumi.Input<String> cdnFrontdoorSecretId,

  /// The SSL certificate type.
  required final pulumi.Input<String> certificateType,

  /// A `cipherSuite` block as defined below.
  required final pulumi.Input<List<GetFrontdoorCustomDomainTlCipherSuite>>
  cipherSuites,
  required final pulumi.Input<String> minimumTlsVersion,

  /// The TLS protocol version that will be used for Https connections.
  required final pulumi.Input<String> minimumVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorSecretId': cdnFrontdoorSecretId,
      'certificateType': certificateType,
      'cipherSuites':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorCustomDomainTlCipherSuite>,
            List<Map<String, dynamic>>
          >(
            cipherSuites,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorCustomDomainTlCipherSuite,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minimumTlsVersion': minimumTlsVersion,
      'minimumVersion': minimumVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorSecretId: pulumi.decodeInput(
        map['cdnFrontdoorSecretId'],
        pulumi.decodeString,
      ),
      certificateType: pulumi.decodeInput(
        map['certificateType'],
        pulumi.decodeString,
      ),
      cipherSuites: pulumi.decodeInput(
        map['cipherSuites'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorCustomDomainTlCipherSuite.fromMap,
        ),
      ),
      minimumTlsVersion: pulumi.decodeInput(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      minimumVersion: pulumi.decodeInput(
        map['minimumVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
