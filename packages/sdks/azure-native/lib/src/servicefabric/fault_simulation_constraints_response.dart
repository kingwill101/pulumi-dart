// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Constraints for Fault Simulation action.
class const FaultSimulationConstraintsResponse({
  /// The absolute expiration timestamp (UTC) after which this fault simulation should be stopped if it's still active.
  final pulumi.Input<String?>? expirationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'expirationTime': ?expirationTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
