// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudApigeeV1TlsInfoCommonName({
  /// The TLS Common Name string of the certificate.
  final pulumi.Input<String?>? value,

  /// Indicates whether the cert should be matched against as a wildcard cert.
  final pulumi.Input<bool?>? wildcardMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': ?value, 'wildcardMatch': ?wildcardMatch};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      wildcardMatch: pulumi.decodeOptionalInput(
        map['wildcardMatch'],
        pulumi.decodeBool,
      ),
    );
  }
}
