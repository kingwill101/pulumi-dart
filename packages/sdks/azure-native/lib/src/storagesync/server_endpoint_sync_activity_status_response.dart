// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sync Session status object.
class const ServerEndpointSyncActivityStatusResponse({
  /// Applied bytes
  required final pulumi.Input<double> appliedBytes,

  /// Applied item count.
  required final pulumi.Input<double> appliedItemCount,

  /// Per item error count
  required final pulumi.Input<double> perItemErrorCount,

  /// Session minutes remaining (if available)
  required final pulumi.Input<int> sessionMinutesRemaining,

  /// Sync mode
  required final pulumi.Input<String> syncMode,

  /// Timestamp when properties were updated
  required final pulumi.Input<String> timestamp,

  /// Total bytes (if available)
  required final pulumi.Input<double> totalBytes,

  /// Total item count (if available)
  required final pulumi.Input<double> totalItemCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliedBytes': appliedBytes,
      'appliedItemCount': appliedItemCount,
      'perItemErrorCount': perItemErrorCount,
      'sessionMinutesRemaining': sessionMinutesRemaining,
      'syncMode': syncMode,
      'timestamp': timestamp,
      'totalBytes': totalBytes,
      'totalItemCount': totalItemCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliedBytes: pulumi.decodeInput(
        map['appliedBytes'],
        pulumi.decodeNumber,
      ),
      appliedItemCount: pulumi.decodeInput(
        map['appliedItemCount'],
        pulumi.decodeNumber,
      ),
      perItemErrorCount: pulumi.decodeInput(
        map['perItemErrorCount'],
        pulumi.decodeNumber,
      ),
      sessionMinutesRemaining: pulumi.decodeInput(
        map['sessionMinutesRemaining'],
        pulumi.decodeInt,
      ),
      syncMode: pulumi.decodeInput(map['syncMode'], pulumi.decodeString),
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
      totalBytes: pulumi.decodeInput(map['totalBytes'], pulumi.decodeNumber),
      totalItemCount: pulumi.decodeInput(
        map['totalItemCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
