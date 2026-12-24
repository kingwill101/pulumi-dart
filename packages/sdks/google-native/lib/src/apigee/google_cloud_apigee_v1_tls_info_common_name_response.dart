// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoogleCloudApigeeV1TlsInfoCommonNameResponse({
  /// The TLS Common Name string of the certificate.
  required final pulumi.Input<String> value,

  /// Indicates whether the cert should be matched against as a wildcard cert.
  required final pulumi.Input<bool> wildcardMatch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': value, 'wildcardMatch': wildcardMatch};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      wildcardMatch: pulumi.decodeInput(
        map['wildcardMatch'],
        pulumi.decodeBool,
      ),
    );
  }
}
