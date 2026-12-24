// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cert_manager_issuer_ref.dart';
import 'cert_manager_private_key.dart';
import 'san_for_cert.dart';

/// Automatic TLS server certificate management with cert-manager
class const CertManagerCertificateSpec({
  /// Lifetime of certificate. Must be specified using a Go time.Duration format (h|m|s). E.g. 240h for 240 hours and 45m for 45 minutes.
  final pulumi.Input<String?>? duration,

  /// cert-manager issuerRef.
  required final pulumi.Input<CertManagerIssuerRef> issuerRef,

  /// Type of certificate private key.
  final pulumi.Input<CertManagerPrivateKey?>? privateKey,

  /// When to begin renewing certificate. Must be specified using a Go time.Duration format (h|m|s). E.g. 240h for 240 hours and 45m for 45 minutes.
  final pulumi.Input<String?>? renewBefore,

  /// Additional Subject Alternative Names (SANs) to include in the certificate.
  final pulumi.Input<SanForCert?>? san,

  /// Secret for storing server certificate. Any existing data will be overwritten. This is a reference to the secret through an identifying name, not the secret itself.
  final pulumi.Input<String?>? secretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'issuerRef':
          pulumi.Input.mapInputValue<
            CertManagerIssuerRef,
            Map<String, dynamic>
          >(issuerRef, (value) => value.toMap()),
      'privateKey':
          ?pulumi.Input.mapOptionalInputValue<
            CertManagerPrivateKey,
            Map<String, dynamic>
          >(privateKey, (value) => value.toMap()),
      'renewBefore': ?renewBefore,
      'san':
          ?pulumi.Input.mapOptionalInputValue<SanForCert, Map<String, dynamic>>(
            san,
            (value) => value.toMap(),
          ),
      'secretName': ?secretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      issuerRef: pulumi.decodeObjectInput(
        map['issuerRef'],
        CertManagerIssuerRef.fromMap,
      ),
      privateKey: pulumi.decodeOptionalObjectInput(
        map['privateKey'],
        CertManagerPrivateKey.fromMap,
      ),
      renewBefore: pulumi.decodeOptionalInput(
        map['renewBefore'],
        pulumi.decodeString,
      ),
      san: pulumi.decodeOptionalObjectInput(map['san'], SanForCert.fromMap),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
    );
  }
}
