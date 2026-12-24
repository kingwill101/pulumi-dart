// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionBackendServiceTlsSettingsSubjectAltName({
  /// The SAN specified as a DNS Name.
  final pulumi.Input<String?>? dnsName,

  /// The SAN specified as a URI.
  final pulumi.Input<String?>? uniformResourceIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsName': ?dnsName,
      'uniformResourceIdentifier': ?uniformResourceIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      uniformResourceIdentifier: pulumi.decodeOptionalInput(
        map['uniformResourceIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
