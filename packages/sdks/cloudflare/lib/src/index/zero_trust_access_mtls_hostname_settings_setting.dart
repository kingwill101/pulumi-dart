// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessMtlsHostnameSettingsSetting({
  /// Request client certificates for this hostname in China. Can only be set to true if this zone is china network enabled.
  required final pulumi.Input<bool> chinaNetwork,

  /// Client Certificate Forwarding is a feature that takes the client cert provided by the eyeball to the edge, and forwards it to the origin as a HTTP header to allow logging on the origin.
  required final pulumi.Input<bool> clientCertificateForwarding,

  /// The hostname that these settings apply to.
  required final pulumi.Input<String> hostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chinaNetwork': chinaNetwork,
      'clientCertificateForwarding': clientCertificateForwarding,
      'hostname': hostname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chinaNetwork: pulumi.decodeInput(map['chinaNetwork'], pulumi.decodeBool),
      clientCertificateForwarding: pulumi.decodeInput(
        map['clientCertificateForwarding'],
        pulumi.decodeBool,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
    );
  }
}
