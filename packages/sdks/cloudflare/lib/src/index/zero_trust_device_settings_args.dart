// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_device_settings_zero_trust_device_settings_args_doc}
/// The set of arguments for ZeroTrustDeviceSettings.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_device_settings_zero_trust_device_settings_args_doc}
class const ZeroTrustDeviceSettingsArgs({
  required final pulumi.Input<String> accountId,

  /// Sets the time limit, in seconds, that a user can use an override code to bypass WARP.
  final pulumi.Input<double?>? disableForTime,

  /// Controls whether the external emergency disconnect feature is enabled.
  final pulumi.Input<bool?>? externalEmergencySignalEnabled,

  /// The SHA256 fingerprint (64 hexadecimal characters) of the HTTPS server certificate for the external*emergency*signal_url. If provided, the WARP client will use this value to verify the server's identity. The device will ignore any response if the server's certificate fingerprint does not exactly match this value.
  final pulumi.Input<String?>? externalEmergencySignalFingerprint,

  /// The interval at which the WARP client fetches the emergency disconnect signal, formatted as a duration string (e.g., "5m", "2m30s", "1h"). Minimum 30 seconds.
  final pulumi.Input<String?>? externalEmergencySignalInterval,

  /// The HTTPS URL from which to fetch the emergency disconnect signal. Must use HTTPS and have an IPv4 or IPv6 address as the host.
  final pulumi.Input<String?>? externalEmergencySignalUrl,

  /// Enable gateway proxy filtering on TCP.
  final pulumi.Input<bool?>? gatewayProxyEnabled,

  /// Enable gateway proxy filtering on UDP.
  final pulumi.Input<bool?>? gatewayUdpProxyEnabled,

  /// Enable installation of cloudflare managed root certificate.
  final pulumi.Input<bool?>? rootCertificateInstallationEnabled,

  /// Enable using CGNAT virtual IPv4.
  final pulumi.Input<bool?>? useZtVirtualIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'disableForTime': ?disableForTime,
      'externalEmergencySignalEnabled': ?externalEmergencySignalEnabled,
      'externalEmergencySignalFingerprint': ?externalEmergencySignalFingerprint,
      'externalEmergencySignalInterval': ?externalEmergencySignalInterval,
      'externalEmergencySignalUrl': ?externalEmergencySignalUrl,
      'gatewayProxyEnabled': ?gatewayProxyEnabled,
      'gatewayUdpProxyEnabled': ?gatewayUdpProxyEnabled,
      'rootCertificateInstallationEnabled': ?rootCertificateInstallationEnabled,
      'useZtVirtualIp': ?useZtVirtualIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      disableForTime: pulumi.decodeOptionalInput(
        map['disableForTime'],
        pulumi.decodeNumber,
      ),
      externalEmergencySignalEnabled: pulumi.decodeOptionalInput(
        map['externalEmergencySignalEnabled'],
        pulumi.decodeBool,
      ),
      externalEmergencySignalFingerprint: pulumi.decodeOptionalInput(
        map['externalEmergencySignalFingerprint'],
        pulumi.decodeString,
      ),
      externalEmergencySignalInterval: pulumi.decodeOptionalInput(
        map['externalEmergencySignalInterval'],
        pulumi.decodeString,
      ),
      externalEmergencySignalUrl: pulumi.decodeOptionalInput(
        map['externalEmergencySignalUrl'],
        pulumi.decodeString,
      ),
      gatewayProxyEnabled: pulumi.decodeOptionalInput(
        map['gatewayProxyEnabled'],
        pulumi.decodeBool,
      ),
      gatewayUdpProxyEnabled: pulumi.decodeOptionalInput(
        map['gatewayUdpProxyEnabled'],
        pulumi.decodeBool,
      ),
      rootCertificateInstallationEnabled: pulumi.decodeOptionalInput(
        map['rootCertificateInstallationEnabled'],
        pulumi.decodeBool,
      ),
      useZtVirtualIp: pulumi.decodeOptionalInput(
        map['useZtVirtualIp'],
        pulumi.decodeBool,
      ),
    );
  }
}
