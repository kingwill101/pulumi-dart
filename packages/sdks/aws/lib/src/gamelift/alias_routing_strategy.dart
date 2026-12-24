// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AliasRoutingStrategy({
  /// ID of the GameLift Fleet to point the alias to.
  final pulumi.Input<String?>? fleetId,

  /// Message text to be used with the `TERMINAL` routing strategy.
  final pulumi.Input<String?>? message,

  /// Type of routing strategyE.g., `SIMPLE` or `TERMINAL`
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetId': ?fleetId,
      'message': ?message,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetId: pulumi.decodeOptionalInput(map['fleetId'], pulumi.decodeString),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
