// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CaCertificateValidity({
  /// The certificate is not valid after this date.
  final pulumi.Input<String?>? notAfter,

  /// The certificate is not valid before this date.
  final pulumi.Input<String?>? notBefore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'notAfter': ?notAfter, 'notBefore': ?notBefore};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notAfter: pulumi.decodeOptionalInput(
        map['notAfter'],
        pulumi.decodeString,
      ),
      notBefore: pulumi.decodeOptionalInput(
        map['notBefore'],
        pulumi.decodeString,
      ),
    );
  }
}
