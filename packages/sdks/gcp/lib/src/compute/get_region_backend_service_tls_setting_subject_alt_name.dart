// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionBackendServiceTlsSettingSubjectAltName({
  /// The SAN specified as a DNS Name.
  required final pulumi.Input<String> dnsName,

  /// The SAN specified as a URI.
  required final pulumi.Input<String> uniformResourceIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsName': dnsName,
      'uniformResourceIdentifier': uniformResourceIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeInput(map['dnsName'], pulumi.decodeString),
      uniformResourceIdentifier: pulumi.decodeInput(
        map['uniformResourceIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
