// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZeroTrustDeviceSettings.
class const GetZeroTrustDeviceSettingsResult({
  final String? accountId,

  /// Sets the time limit, in seconds, that a user can use an override code to bypass WARP.
  final double? disableForTime,

  /// Controls whether the external emergency disconnect feature is enabled.
  final bool? externalEmergencySignalEnabled,

  /// The SHA256 fingerprint (64 hexadecimal characters) of the HTTPS server certificate for the external*emergency*signal_url. If provided, the WARP client will use this value to verify the server's identity. The device will ignore any response if the server's certificate fingerprint does not exactly match this value.
  final String? externalEmergencySignalFingerprint,

  /// The interval at which the WARP client fetches the emergency disconnect signal, formatted as a duration string (e.g., "5m", "2m30s", "1h"). Minimum 30 seconds.
  final String? externalEmergencySignalInterval,

  /// The HTTPS URL from which to fetch the emergency disconnect signal. Must use HTTPS and have an IPv4 or IPv6 address as the host.
  final String? externalEmergencySignalUrl,

  /// Enable gateway proxy filtering on TCP.
  final bool? gatewayProxyEnabled,

  /// Enable gateway proxy filtering on UDP.
  final bool? gatewayUdpProxyEnabled,

  /// The ID of this resource.
  final String? id,

  /// Enable installation of cloudflare managed root certificate.
  final bool? rootCertificateInstallationEnabled,

  /// Enable using CGNAT virtual IPv4.
  final bool? useZtVirtualIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'disableForTime': ?disableForTime,
      'externalEmergencySignalEnabled': ?externalEmergencySignalEnabled,
      'externalEmergencySignalFingerprint': ?externalEmergencySignalFingerprint,
      'externalEmergencySignalInterval': ?externalEmergencySignalInterval,
      'externalEmergencySignalUrl': ?externalEmergencySignalUrl,
      'gatewayProxyEnabled': ?gatewayProxyEnabled,
      'gatewayUdpProxyEnabled': ?gatewayUdpProxyEnabled,
      'id': ?id,
      'rootCertificateInstallationEnabled': ?rootCertificateInstallationEnabled,
      'useZtVirtualIp': ?useZtVirtualIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      disableForTime: pulumi.decodeOptional(
        map['disableForTime'],
        pulumi.decodeNumber,
      ),
      externalEmergencySignalEnabled: pulumi.decodeOptional(
        map['externalEmergencySignalEnabled'],
        pulumi.decodeBool,
      ),
      externalEmergencySignalFingerprint: pulumi.decodeOptional(
        map['externalEmergencySignalFingerprint'],
        pulumi.decodeString,
      ),
      externalEmergencySignalInterval: pulumi.decodeOptional(
        map['externalEmergencySignalInterval'],
        pulumi.decodeString,
      ),
      externalEmergencySignalUrl: pulumi.decodeOptional(
        map['externalEmergencySignalUrl'],
        pulumi.decodeString,
      ),
      gatewayProxyEnabled: pulumi.decodeOptional(
        map['gatewayProxyEnabled'],
        pulumi.decodeBool,
      ),
      gatewayUdpProxyEnabled: pulumi.decodeOptional(
        map['gatewayUdpProxyEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      rootCertificateInstallationEnabled: pulumi.decodeOptional(
        map['rootCertificateInstallationEnabled'],
        pulumi.decodeBool,
      ),
      useZtVirtualIp: pulumi.decodeOptional(
        map['useZtVirtualIp'],
        pulumi.decodeBool,
      ),
    );
  }
}
