// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificatePackCertificateGeoRestrictions({
  /// Available values: "us", "eu", "highestSecurity".
  final pulumi.Input<String?>? label,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'label': ?label};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
    );
  }
}
