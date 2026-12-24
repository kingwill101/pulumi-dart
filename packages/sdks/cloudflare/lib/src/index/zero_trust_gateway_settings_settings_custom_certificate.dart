// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustGatewaySettingsSettingsCustomCertificate({
  /// Indicate the internal certificate status.
  final pulumi.Input<String?>? bindingStatus,

  /// Specify whether to enable a custom certificate authority for signing Gateway traffic.
  required final pulumi.Input<bool> enabled,

  /// Specify the UUID of the certificate (ID from MTLS certificate store).
  final pulumi.Input<String?>? id,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingStatus': ?bindingStatus,
      'enabled': enabled,
      'id': ?id,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingStatus: pulumi.decodeOptionalInput(
        map['bindingStatus'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
