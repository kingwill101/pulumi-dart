// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateTemplatePredefinedValuesCaOptions({
  /// Optional. Refers to the "CA" X.509 extension, which is a boolean value. When this value is true, the "CA" in Basic Constraints extension will be set to true.
  final pulumi.Input<bool?>? isCa,

  /// Optional. Refers to the "path length constraint" in Basic Constraints extension. For a CA certificate, this value describes the depth of
  /// subordinate CA certificates that are allowed. If this value is less than 0, the request will fail.
  final pulumi.Input<int?>? maxIssuerPathLength,

  /// Optional. When true, the "CA" in Basic Constraints extension will be set to null and omitted from the CA certificate.
  /// If both `isCa` and `nullCa` are unset, the "CA" in Basic Constraints extension will be set to false.
  /// Note that the behavior when `isCa = false` for this resource is different from the behavior in the Certificate Authority, Certificate and CaPool resources.
  final pulumi.Input<bool?>? nullCa,

  /// Optional. When true, the "path length constraint" in Basic Constraints extension will be set to 0.
  /// if both `maxIssuerPathLength` and `zeroMaxIssuerPathLength` are unset,
  /// the max path length will be omitted from the CA certificate.
  final pulumi.Input<bool?>? zeroMaxIssuerPathLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isCa': ?isCa,
      'maxIssuerPathLength': ?maxIssuerPathLength,
      'nullCa': ?nullCa,
      'zeroMaxIssuerPathLength': ?zeroMaxIssuerPathLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isCa: pulumi.decodeOptionalInput(map['isCa'], pulumi.decodeBool),
      maxIssuerPathLength: pulumi.decodeOptionalInput(
        map['maxIssuerPathLength'],
        pulumi.decodeInt,
      ),
      nullCa: pulumi.decodeOptionalInput(map['nullCa'], pulumi.decodeBool),
      zeroMaxIssuerPathLength: pulumi.decodeOptionalInput(
        map['zeroMaxIssuerPathLength'],
        pulumi.decodeBool,
      ),
    );
  }
}
