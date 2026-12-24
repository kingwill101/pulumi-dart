// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_hostname_ssl_custom_cert_bundle.dart';
import 'custom_hostname_ssl_settings.dart';

class const CustomHostnameSsl({
  /// A ubiquitous bundle has the highest probability of being verified everywhere, even by clients using outdated or unusual trust stores. An optimal bundle uses the shortest chain and newest intermediates. And the force bundle verifies the chain, but does not otherwise modify it.
  /// Available values: "ubiquitous", "optimal", "force".
  final pulumi.Input<String?>? bundleMethod,

  /// The Certificate Authority that will issue the certificate.
  /// Available values: "digicert", "google", "lets*encrypt", "ssl*com".
  final pulumi.Input<String?>? certificateAuthority,

  /// Whether or not to add Cloudflare Branding for the order.  This will add a subdomain of sni.cloudflaressl.com as the Common Name if set to true.
  final pulumi.Input<bool?>? cloudflareBranding,

  /// Array of custom certificate and key pairs (1 or 2 pairs allowed).
  final pulumi.Input<List<CustomHostnameSslCustomCertBundle>?>?
  customCertBundles,

  /// If a custom uploaded certificate is used.
  final pulumi.Input<String?>? customCertificate,

  /// The identifier for the Custom CSR that was used.
  final pulumi.Input<String?>? customCsrId,

  /// The key for a custom uploaded certificate.
  final pulumi.Input<String?>? customKey,

  /// Domain control validation (DCV) method used for this hostname.
  /// Available values: "http", "txt", "email".
  final pulumi.Input<String?>? method,

  /// SSL specific settings.
  final pulumi.Input<CustomHostnameSslSettings?>? settings,

  /// Level of validation to be used for this hostname. Domain validation (dv) must be used.
  /// Available values: "dv".
  final pulumi.Input<String?>? type,

  /// Indicates whether the certificate covers a wildcard.
  final pulumi.Input<bool?>? wildcard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleMethod': ?bundleMethod,
      'certificateAuthority': ?certificateAuthority,
      'cloudflareBranding': ?cloudflareBranding,
      'customCertBundles':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomHostnameSslCustomCertBundle>,
            List<Map<String, dynamic>>
          >(
            customCertBundles,
            (value) =>
                pulumi.Input.encodeList<
                  CustomHostnameSslCustomCertBundle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customCertificate': ?customCertificate,
      'customCsrId': ?customCsrId,
      'customKey': ?customKey,
      'method': ?method,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            CustomHostnameSslSettings,
            Map<String, dynamic>
          >(settings, (value) => value.toMap()),
      'type': ?type,
      'wildcard': ?wildcard,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleMethod: pulumi.decodeOptionalInput(
        map['bundleMethod'],
        pulumi.decodeString,
      ),
      certificateAuthority: pulumi.decodeOptionalInput(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      cloudflareBranding: pulumi.decodeOptionalInput(
        map['cloudflareBranding'],
        pulumi.decodeBool,
      ),
      customCertBundles: pulumi.decodeOptionalInput(
        map['customCertBundles'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomHostnameSslCustomCertBundle.fromMap,
        ),
      ),
      customCertificate: pulumi.decodeOptionalInput(
        map['customCertificate'],
        pulumi.decodeString,
      ),
      customCsrId: pulumi.decodeOptionalInput(
        map['customCsrId'],
        pulumi.decodeString,
      ),
      customKey: pulumi.decodeOptionalInput(
        map['customKey'],
        pulumi.decodeString,
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      settings: pulumi.decodeOptionalObjectInput(
        map['settings'],
        CustomHostnameSslSettings.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      wildcard: pulumi.decodeOptionalInput(map['wildcard'], pulumi.decodeBool),
    );
  }
}
