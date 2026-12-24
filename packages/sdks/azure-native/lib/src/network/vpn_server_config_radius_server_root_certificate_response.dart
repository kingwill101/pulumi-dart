// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of Radius Server root certificate of VpnServerConfiguration.
class const VpnServerConfigRadiusServerRootCertificateResponse({
  /// The certificate name.
  final pulumi.Input<String?>? name,

  /// The certificate public data.
  final pulumi.Input<String?>? publicCertData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'publicCertData': ?publicCertData};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicCertData: pulumi.decodeOptionalInput(
        map['publicCertData'],
        pulumi.decodeString,
      ),
    );
  }
}
