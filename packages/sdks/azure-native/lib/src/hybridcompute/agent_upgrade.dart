// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The info w.r.t Agent Upgrade.
class const AgentUpgrade({
  /// The correlation ID passed in from RSM per upgrade.
  final pulumi.Input<String?>? correlationId,

  /// Specifies the version info w.r.t AgentUpgrade for the machine.
  final pulumi.Input<String?>? desiredVersion,

  /// Specifies if RSM should try to upgrade this machine
  final pulumi.Input<bool?>? enableAutomaticUpgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'correlationId': ?correlationId,
      'desiredVersion': ?desiredVersion,
      'enableAutomaticUpgrade': ?enableAutomaticUpgrade,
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
    );
  }
}
