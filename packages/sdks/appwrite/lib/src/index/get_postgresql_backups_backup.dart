import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPostgresqlBackupsBackup({
  /// When the backup finished, in ISO 8601 format.
  required final pulumi.Input<String> completedAt,

  /// The creation timestamp in ISO 8601 format.
  required final pulumi.Input<String> createdAt,

  /// The error message when the backup failed.
  required final pulumi.Input<String> error,

  /// When the backup expires, in ISO 8601 format.
  required final pulumi.Input<String> expiresAt,

  /// Why the backend ran a different type than requested. Empty when it ran as requested.
  required final pulumi.Input<String> fallbackReason,

  /// The backup ID.
  required final pulumi.Input<String> id,

  /// The transaction-log position the backup anchors at, in the engine's own notation. Empty for backup types that carry none.
  required final pulumi.Input<String> logPosition,

  /// The policy that produced the backup, when it came from a schedule.
  required final pulumi.Input<String> policyId,

  /// The backup type that was asked for. Differs from `type` when the backend could not run it and fell back.
  required final pulumi.Input<String> requestedType,

  /// The backup size in bytes.
  required final pulumi.Input<int> sizeBytes,

  /// When the backup started, in ISO 8601 format.
  required final pulumi.Input<String> startedAt,

  /// `pending`, `running`, `completed`, `failed` or `verified`.
  required final pulumi.Input<String> status,

  /// What started the backup: `manual` or `schedule`.
  required final pulumi.Input<String> trigger,

  /// The backup type that ran: `full`, `incremental` or `wal`.
  required final pulumi.Input<String> type,

  /// When the backup was verified, in ISO 8601 format.
  required final pulumi.Input<String> verifiedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completedAt': completedAt,
      'createdAt': createdAt,
      'error': error,
      'expiresAt': expiresAt,
      'fallbackReason': fallbackReason,
      'id': id,
      'logPosition': logPosition,
      'policyId': policyId,
      'requestedType': requestedType,
      'sizeBytes': sizeBytes,
      'startedAt': startedAt,
      'status': status,
      'trigger': trigger,
      'type': type,
      'verifiedAt': verifiedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completedAt: pulumi.decodeInput(map['completedAt'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      error: pulumi.decodeInput(map['error'], pulumi.decodeString),
      expiresAt: pulumi.decodeInput(map['expiresAt'], pulumi.decodeString),
      fallbackReason: pulumi.decodeInput(
        map['fallbackReason'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      logPosition: pulumi.decodeInput(map['logPosition'], pulumi.decodeString),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
      requestedType: pulumi.decodeInput(
        map['requestedType'],
        pulumi.decodeString,
      ),
      sizeBytes: pulumi.decodeInput(map['sizeBytes'], pulumi.decodeInt),
      startedAt: pulumi.decodeInput(map['startedAt'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      trigger: pulumi.decodeInput(map['trigger'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      verifiedAt: pulumi.decodeInput(map['verifiedAt'], pulumi.decodeString),
    );
  }
}
