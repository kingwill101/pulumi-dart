// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_custom_domain_tls_cipher_suite.dart';

class const FrontdoorCustomDomainTls({
  /// Resource ID of the Front Door Secret.
  ///
  /// &gt; **Note:** `cdnFrontdoorSecretId` must be specified when `certificateType` is `CustomerCertificate` and must not be specified when `certificateType` is `ManagedCertificate`.
  final pulumi.Input<String?>? cdnFrontdoorSecretId,

  /// Defines the source of the SSL certificate. Possible values are `CustomerCertificate` and `ManagedCertificate`. Defaults to `ManagedCertificate`.
  ///
  /// &gt; **Note:** It may take up to 15 minutes for the Front Door Service to validate the state and domain ownership of the Custom Domain.
  ///
  /// &gt; **Note:** When `certificateType` is `ManagedCertificate`, `hostName` must not exceed 64 characters. Azure Front Door supports managed certificates for apex and wildcard domains, but apex-domain certificate rotation can require revalidation of domain ownership and wildcard-domain managed certificates are not rotated automatically.
  final pulumi.Input<String?>? certificateType,

  /// A `cipherSuite` block as defined below.
  final pulumi.Input<FrontdoorCustomDomainTlsCipherSuite?>? cipherSuite,
  final pulumi.Input<String?>? minimumTlsVersion,

  /// TLS protocol version that will be used for HTTPS. The only possible value is `TLS12`. Defaults to `TLS12`.
  final pulumi.Input<String?>? minimumVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnFrontdoorSecretId': ?cdnFrontdoorSecretId,
      'certificateType': ?certificateType,
      'cipherSuite':
          ?pulumi.Input.mapOptionalInputValue<
            FrontdoorCustomDomainTlsCipherSuite,
            Map<String, dynamic>
          >(cipherSuite, (value) => value.toMap()),
      'minimumTlsVersion': ?minimumTlsVersion,
      'minimumVersion': ?minimumVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnFrontdoorSecretId: pulumi.decodeOptionalInput(
        map['cdnFrontdoorSecretId'],
        pulumi.decodeString,
      ),
      certificateType: pulumi.decodeOptionalInput(
        map['certificateType'],
        pulumi.decodeString,
      ),
      cipherSuite: pulumi.decodeOptionalObjectInput(
        map['cipherSuite'],
        FrontdoorCustomDomainTlsCipherSuite.fromMap,
      ),
      minimumTlsVersion: pulumi.decodeOptionalInput(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      minimumVersion: pulumi.decodeOptionalInput(
        map['minimumVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
