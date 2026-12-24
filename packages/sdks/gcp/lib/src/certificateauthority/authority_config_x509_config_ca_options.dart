// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthorityConfigX509ConfigCaOptions({
  /// When true, the "CA" in Basic Constraints extension will be set to true.
  required final pulumi.Input<bool> isCa,

  /// Refers to the "path length constraint" in Basic Constraints extension. For a CA certificate, this value describes the depth of
  /// subordinate CA certificates that are allowed. If this value is less than 0, the request will fail. Setting the value to 0
  /// requires setting `zeroMaxIssuerPathLength = true`.
  final pulumi.Input<int?>? maxIssuerPathLength,

  /// When true, the "CA" in Basic Constraints extension will be set to false.
  /// If both `isCa` and `nonCa` are unset, the extension will be omitted from the CA certificate.
  final pulumi.Input<bool?>? nonCa,

  /// When true, the "path length constraint" in Basic Constraints extension will be set to 0.
  /// If both `maxIssuerPathLength` and `zeroMaxIssuerPathLength` are unset,
  /// the max path length will be omitted from the CA certificate.
  final pulumi.Input<bool?>? zeroMaxIssuerPathLength,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isCa': isCa,
      'maxIssuerPathLength': ?maxIssuerPathLength,
      'nonCa': ?nonCa,
      'zeroMaxIssuerPathLength': ?zeroMaxIssuerPathLength,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isCa: pulumi.decodeInput(map['isCa'], pulumi.decodeBool),
      maxIssuerPathLength: pulumi.decodeOptionalInput(
        map['maxIssuerPathLength'],
        pulumi.decodeInt,
      ),
      nonCa: pulumi.decodeOptionalInput(map['nonCa'], pulumi.decodeBool),
      zeroMaxIssuerPathLength: pulumi.decodeOptionalInput(
        map['zeroMaxIssuerPathLength'],
        pulumi.decodeBool,
      ),
    );
  }
}
