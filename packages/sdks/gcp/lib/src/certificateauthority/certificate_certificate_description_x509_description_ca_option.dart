// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateCertificateDescriptionX509DescriptionCaOption({
  /// When true, the "CA" in Basic Constraints extension will be set to true.
  final pulumi.Input<bool?>? isCa,

  /// Refers to the "path length constraint" in Basic Constraints extension. For a CA certificate, this value describes the depth of
  /// subordinate CA certificates that are allowed. If this value is less than 0, the request will fail.
  final pulumi.Input<int?>? maxIssuerPathLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isCa': ?isCa,
      'maxIssuerPathLength': ?maxIssuerPathLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isCa: pulumi.decodeOptionalInput(map['isCa'], pulumi.decodeBool),
      maxIssuerPathLength: pulumi.decodeOptionalInput(
        map['maxIssuerPathLength'],
        pulumi.decodeInt,
      ),
    );
  }
}
