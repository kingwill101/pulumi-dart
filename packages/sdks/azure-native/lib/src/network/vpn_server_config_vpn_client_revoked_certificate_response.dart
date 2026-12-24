// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the revoked VPN client certificate of VpnServerConfiguration.
class const VpnServerConfigVpnClientRevokedCertificateResponse({
  /// The certificate name.
  final pulumi.Input<String?>? name,

  /// The revoked VPN client certificate thumbprint.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'thumbprint': ?thumbprint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
