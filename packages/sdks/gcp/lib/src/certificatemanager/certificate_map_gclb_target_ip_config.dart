// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateMapGclbTargetIpConfig({
  /// An external IP address
  final pulumi.Input<String?>? ipAddress,

  /// A list of ports
  final pulumi.Input<List<int>?>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddress': ?ipAddress, 'ports': ?ports};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
