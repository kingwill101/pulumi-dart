// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageRcm mobility agent details.
class const InMageRcmMobilityAgentDetailsResponse({
  /// The agent version expiry date.
  required final pulumi.Input<String> agentVersionExpiryDate,

  /// The driver version.
  required final pulumi.Input<String> driverVersion,

  /// The driver version expiry date.
  required final pulumi.Input<String> driverVersionExpiryDate,

  /// A value indicating whether agent is upgradeable or not.
  required final pulumi.Input<String> isUpgradeable,

  /// The time of the last heartbeat received from the agent.
  required final pulumi.Input<String> lastHeartbeatUtc,

  /// The latest agent version release date.
  required final pulumi.Input<String> latestAgentReleaseDate,

  /// The latest upgradeable version available without reboot.
  required final pulumi.Input<String> latestUpgradableVersionWithoutReboot,

  /// The latest agent version available.
  required final pulumi.Input<String> latestVersion,

  /// The whether update is possible or not.
  required final pulumi.Input<List<String>> reasonsBlockingUpgrade,

  /// The agent version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentVersionExpiryDate': agentVersionExpiryDate,
      'driverVersion': driverVersion,
      'driverVersionExpiryDate': driverVersionExpiryDate,
      'isUpgradeable': isUpgradeable,
      'lastHeartbeatUtc': lastHeartbeatUtc,
      'latestAgentReleaseDate': latestAgentReleaseDate,
      'latestUpgradableVersionWithoutReboot':
          latestUpgradableVersionWithoutReboot,
      'latestVersion': latestVersion,
      'reasonsBlockingUpgrade': reasonsBlockingUpgrade,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentVersionExpiryDate: pulumi.decodeInput(
        map['agentVersionExpiryDate'],
        pulumi.decodeString,
      ),
      driverVersion: pulumi.decodeInput(
        map['driverVersion'],
        pulumi.decodeString,
      ),
      driverVersionExpiryDate: pulumi.decodeInput(
        map['driverVersionExpiryDate'],
        pulumi.decodeString,
      ),
      isUpgradeable: pulumi.decodeInput(
        map['isUpgradeable'],
        pulumi.decodeString,
      ),
      lastHeartbeatUtc: pulumi.decodeInput(
        map['lastHeartbeatUtc'],
        pulumi.decodeString,
      ),
      latestAgentReleaseDate: pulumi.decodeInput(
        map['latestAgentReleaseDate'],
        pulumi.decodeString,
      ),
      latestUpgradableVersionWithoutReboot: pulumi.decodeInput(
        map['latestUpgradableVersionWithoutReboot'],
        pulumi.decodeString,
      ),
      latestVersion: pulumi.decodeInput(
        map['latestVersion'],
        pulumi.decodeString,
      ),
      reasonsBlockingUpgrade: pulumi.decodeInput(
        map['reasonsBlockingUpgrade'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
