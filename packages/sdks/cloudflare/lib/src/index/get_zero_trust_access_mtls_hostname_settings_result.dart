// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustAccessMtlsHostnameSettings.
class const GetZeroTrustAccessMtlsHostnameSettingsResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// Request client certificates for this hostname in China. Can only be set to true if this zone is china network enabled.
  final bool? chinaNetwork,

  /// Client Certificate Forwarding is a feature that takes the client cert provided by the eyeball to the edge, and forwards it to the origin as a HTTP header to allow logging on the origin.
  final bool? clientCertificateForwarding,

  /// The hostname that these settings apply to.
  final String? hostname,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'chinaNetwork': ?chinaNetwork,
      'clientCertificateForwarding': ?clientCertificateForwarding,
      'hostname': ?hostname,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      chinaNetwork: pulumi.decodeOptional(
        map['chinaNetwork'],
        pulumi.decodeBool,
      ),
      clientCertificateForwarding: pulumi.decodeOptional(
        map['clientCertificateForwarding'],
        pulumi.decodeBool,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
