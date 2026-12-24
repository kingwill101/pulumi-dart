// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthoritySubordinateConfigPemIssuerChain({
  /// Expected to be in leaf-to-root order according to RFC 5246.
  final pulumi.Input<List<String>?>? pemCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pemCertificates': ?pemCertificates};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pemCertificates: pulumi.decodeOptionalInput(
        map['pemCertificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
