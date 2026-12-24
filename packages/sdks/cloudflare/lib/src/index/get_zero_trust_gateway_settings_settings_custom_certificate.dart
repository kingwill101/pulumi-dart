// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustGatewaySettingsSettingsCustomCertificate({
  /// Indicate the internal certificate status.
  required final pulumi.Input<String> bindingStatus,

  /// Specify whether to enable a custom certificate authority for signing Gateway traffic.
  required final pulumi.Input<bool> enabled,

  /// Specify the UUID of the certificate (ID from MTLS certificate store).
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bindingStatus': bindingStatus,
      'enabled': enabled,
      'id': id,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bindingStatus: pulumi.decodeInput(
        map['bindingStatus'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
