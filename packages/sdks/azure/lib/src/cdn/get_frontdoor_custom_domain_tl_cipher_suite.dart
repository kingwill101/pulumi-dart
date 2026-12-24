// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_custom_domain_tl_cipher_suite_custom_cipher.dart';

class const GetFrontdoorCustomDomainTlCipherSuite({
  /// A `customCiphers` block as defined below.
  required final pulumi.Input<
    List<GetFrontdoorCustomDomainTlCipherSuiteCustomCipher>
  >
  customCiphers,

  /// The TLS policy type used for this Front Door Custom Domain.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customCiphers':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorCustomDomainTlCipherSuiteCustomCipher>,
            List<Map<String, dynamic>>
          >(
            customCiphers,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorCustomDomainTlCipherSuiteCustomCipher,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customCiphers: pulumi.decodeInput(
        map['customCiphers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorCustomDomainTlCipherSuiteCustomCipher.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
