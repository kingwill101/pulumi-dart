// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Backend address of an application gateway.
class const ApplicationGatewayBackendAddressResponse({
  /// Fully qualified domain name (FQDN).
  final pulumi.Input<String?>? fqdn,

  /// IP address.
  final pulumi.Input<String?>? ipAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fqdn': ?fqdn, 'ipAddress': ?ipAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
