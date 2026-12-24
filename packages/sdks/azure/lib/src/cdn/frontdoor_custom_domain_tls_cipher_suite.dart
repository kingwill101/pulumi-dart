// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_custom_domain_tls_cipher_suite_custom_ciphers.dart';

class const FrontdoorCustomDomainTlsCipherSuite({
  /// A `customCiphers` block as defined below.
  ///
  /// &gt; **Note:** The `customCiphers` block is required when `type` is set to `Customized` and must not be specified otherwise.
  final pulumi.Input<FrontdoorCustomDomainTlsCipherSuiteCustomCiphers?>?
  customCiphers,

  /// The cipher suite set type. Possible values are `Customized`, `TLS12_2022`, and `TLS12_2023`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customCiphers':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorCustomDomainTlsCipherSuiteCustomCiphers,
            Map<String, dynamic>
          >(customCiphers, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customCiphers: pulumi.decodeOptionalObjectInput(
        map['customCiphers'],
        FrontdoorCustomDomainTlsCipherSuiteCustomCiphers.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
