// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Last Run properties.
class const LastRunPropertiesResponse({
  /// Attestation state of the last run of this Drill.
  required final pulumi.Input<String> lastRunAttestation,

  /// Timespan of the last run of this Drill.
  required final pulumi.Input<String> lastRunDuration,

  /// Status of the last run of this Drill.
  required final pulumi.Input<String> lastRunState,

  /// Timestamp of the last run of this Drill.
  required final pulumi.Input<String> lastRunTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastRunAttestation': lastRunAttestation,
      'lastRunDuration': lastRunDuration,
      'lastRunState': lastRunState,
      'lastRunTime': lastRunTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastRunAttestation: pulumi.decodeInput(
        map['lastRunAttestation'],
        pulumi.decodeString,
      ),
      lastRunDuration: pulumi.decodeInput(
        map['lastRunDuration'],
        pulumi.decodeString,
      ),
      lastRunState: pulumi.decodeInput(
        map['lastRunState'],
        pulumi.decodeString,
      ),
      lastRunTime: pulumi.decodeInput(map['lastRunTime'], pulumi.decodeString),
    );
  }
}
