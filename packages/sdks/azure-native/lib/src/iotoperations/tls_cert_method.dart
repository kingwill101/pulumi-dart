// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cert_manager_certificate_spec.dart';
import 'x509_manual_certificate.dart';

/// Collection of different TLS types, NOTE- Enum at a time only one of them needs to be supported
class const TlsCertMethod({
  /// Option 1 - Automatic TLS server certificate management with cert-manager.
  final pulumi.Input<CertManagerCertificateSpec?>? certManagerCertificateSpec,

  /// Option 2 - Manual TLS server certificate management through a defined secret.
  final pulumi.Input<X509ManualCertificate?>? manual,

  /// Mode of TLS server certificate management.
  required final pulumi.Input<dynamic> mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certManagerCertificateSpec':
          ?pulumi.Input.mapOptionalInputValue<
            CertManagerCertificateSpec,
            Map<String, dynamic>
          >(certManagerCertificateSpec, (value) => value.toMap()),
      'manual':
          ?pulumi.Input.mapOptionalInputValue<
            X509ManualCertificate,
            Map<String, dynamic>
          >(manual, (value) => value.toMap()),
      'mode': mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certManagerCertificateSpec: pulumi.decodeOptionalObjectInput(
        map['certManagerCertificateSpec'],
        CertManagerCertificateSpec.fromMap,
      ),
      manual: pulumi.decodeOptionalObjectInput(
        map['manual'],
        X509ManualCertificate.fromMap,
      ),
      mode: pulumi.decodeInput(map['mode'], (value) => value),
    );
  }
}
