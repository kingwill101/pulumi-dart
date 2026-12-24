// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'afd_minimum_tls_version.dart';
import 'afddomain_https_customized_cipher_suite_set.dart';
import 'resource_reference.dart';

/// The JSON object that contains the properties to secure a domain.
class const AFDDomainHttpsParameters({
  /// Defines the source of the SSL certificate.
  required final pulumi.Input<dynamic> certificateType,

  /// cipher suite set type that will be used for Https
  final pulumi.Input<dynamic>? cipherSuiteSetType,

  /// Customized cipher suites object that will be used for Https when cipherSuiteSetType is Customized.
  final pulumi.Input<AFDDomainHttpsCustomizedCipherSuiteSet?>?
  customizedCipherSuiteSet,

  /// TLS protocol version that will be used for Https when cipherSuiteSetType is Customized.
  final pulumi.Input<AfdMinimumTlsVersion?>? minimumTlsVersion,

  /// Resource reference to the secret. ie. subs/rg/profile/secret
  final pulumi.Input<ResourceReference?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateType': certificateType,
      'cipherSuiteSetType': ?cipherSuiteSetType,
      'customizedCipherSuiteSet':
          ?pulumi.Input.mapOptionalInputValue<
            AFDDomainHttpsCustomizedCipherSuiteSet,
            Map<String, dynamic>
          >(customizedCipherSuiteSet, (value) => value.toMap()),
      'minimumTlsVersion':
          ?pulumi.Input.mapOptionalInputValue<AfdMinimumTlsVersion, String>(
            minimumTlsVersion,
            (value) => value.wireValue,
          ),
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceReference,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateType: pulumi.decodeInput(
        map['certificateType'],
        (value) => value,
      ),
      cipherSuiteSetType: pulumi.decodeOptionalInput(
        map['cipherSuiteSetType'],
        (value) => value,
      ),
      customizedCipherSuiteSet: pulumi.decodeOptionalObjectInput(
        map['customizedCipherSuiteSet'],
        AFDDomainHttpsCustomizedCipherSuiteSet.fromMap,
      ),
      minimumTlsVersion: pulumi.decodeEnumOptionalInput(
        map['minimumTlsVersion'],
        AfdMinimumTlsVersion.fromValue,
      ),
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        ResourceReference.fromMap,
      ),
    );
  }
}
