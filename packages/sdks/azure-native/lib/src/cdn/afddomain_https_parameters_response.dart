// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'afddomain_https_customized_cipher_suite_set_response.dart';
import 'resource_reference_response.dart';

/// The JSON object that contains the properties to secure a domain.
class const AFDDomainHttpsParametersResponse({
  /// Defines the source of the SSL certificate.
  required final pulumi.Input<String> certificateType,

  /// cipher suite set type that will be used for Https
  final pulumi.Input<String?>? cipherSuiteSetType,

  /// Customized cipher suites object that will be used for Https when cipherSuiteSetType is Customized.
  final pulumi.Input<AFDDomainHttpsCustomizedCipherSuiteSetResponse?>?
  customizedCipherSuiteSet,

  /// TLS protocol version that will be used for Https when cipherSuiteSetType is Customized.
  final pulumi.Input<String?>? minimumTlsVersion,

  /// Resource reference to the secret. ie. subs/rg/profile/secret
  final pulumi.Input<ResourceReferenceResponse?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateType': certificateType,
      'cipherSuiteSetType': ?cipherSuiteSetType,
      'customizedCipherSuiteSet':
          ?pulumi.Input.mapOptionalInputValue<
            AFDDomainHttpsCustomizedCipherSuiteSetResponse,
            Map<String, dynamic>
          >(customizedCipherSuiteSet, (value) => value.toMap()),
      'minimumTlsVersion': ?minimumTlsVersion,
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateType: pulumi.decodeInput(
        map['certificateType'],
        pulumi.decodeString,
      ),
      cipherSuiteSetType: pulumi.decodeOptionalInput(
        map['cipherSuiteSetType'],
        pulumi.decodeString,
      ),
      customizedCipherSuiteSet: pulumi.decodeOptionalObjectInput(
        map['customizedCipherSuiteSet'],
        AFDDomainHttpsCustomizedCipherSuiteSetResponse.fromMap,
      ),
      minimumTlsVersion: pulumi.decodeOptionalInput(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        ResourceReferenceResponse.fromMap,
      ),
    );
  }
}
