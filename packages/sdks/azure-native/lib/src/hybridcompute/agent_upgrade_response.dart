// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The info w.r.t Agent Upgrade.
class const AgentUpgradeResponse({
  /// The correlation ID passed in from RSM per upgrade.
  final pulumi.Input<String?>? correlationId,

  /// Specifies the version info w.r.t AgentUpgrade for the machine.
  final pulumi.Input<String?>? desiredVersion,

  /// Specifies if RSM should try to upgrade this machine
  final pulumi.Input<bool?>? enableAutomaticUpgrade,

  /// Specifies the version of the last attempt
  required final pulumi.Input<String> lastAttemptDesiredVersion,

  /// Failure message of last upgrade attempt if any.
  required final pulumi.Input<String> lastAttemptMessage,

  /// Specifies the status of Agent Upgrade.
  required final pulumi.Input<String> lastAttemptStatus,

  /// Timestamp of last upgrade attempt
  required final pulumi.Input<String> lastAttemptTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'correlationId': ?correlationId,
      'desiredVersion': ?desiredVersion,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
      'lastAttemptDesiredVersion': lastAttemptDesiredVersion,
      'lastAttemptMessage': lastAttemptMessage,
      'lastAttemptStatus': lastAttemptStatus,
      'lastAttemptTimestamp': lastAttemptTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      correlationId: pulumi.decodeOptionalInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      desiredVersion: pulumi.decodeOptionalInput(
        map['desiredVersion'],
        pulumi.decodeString,
      ),
      enableAutomaticUpgrade: pulumi.decodeOptionalInput(
        map['enableAutomaticUpgrade'],
        pulumi.decodeBool,
      ),
      lastAttemptDesiredVersion: pulumi.decodeInput(
        map['lastAttemptDesiredVersion'],
        pulumi.decodeString,
      ),
      lastAttemptMessage: pulumi.decodeInput(
        map['lastAttemptMessage'],
        pulumi.decodeString,
      ),
      lastAttemptStatus: pulumi.decodeInput(
        map['lastAttemptStatus'],
        pulumi.decodeString,
      ),
      lastAttemptTimestamp: pulumi.decodeInput(
        map['lastAttemptTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
