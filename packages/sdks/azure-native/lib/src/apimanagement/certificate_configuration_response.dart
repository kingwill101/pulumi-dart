// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_information_response.dart';

/// Certificate configuration which consist of non-trusted intermediates and root certificates.
class const CertificateConfigurationResponse({
  /// Certificate information.
  final pulumi.Input<CertificateInformationResponse?>? certificate,

  /// Certificate Password.
  final pulumi.Input<String?>? certificatePassword,

  /// Base64 Encoded certificate.
  final pulumi.Input<String?>? encodedCertificate,

  /// The System.Security.Cryptography.x509certificates.StoreName certificate store location. Only Root and CertificateAuthority are valid locations.
  required final pulumi.Input<String> storeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            CertificateInformationResponse,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'certificatePassword': ?certificatePassword,
      'encodedCertificate': ?encodedCertificate,
      'storeName': storeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        CertificateInformationResponse.fromMap,
      ),
      certificatePassword: pulumi.decodeOptionalInput(
        map['certificatePassword'],
        pulumi.decodeString,
      ),
      encodedCertificate: pulumi.decodeOptionalInput(
        map['encodedCertificate'],
        pulumi.decodeString,
      ),
      storeName: pulumi.decodeInput(map['storeName'], pulumi.decodeString),
    );
  }
}
