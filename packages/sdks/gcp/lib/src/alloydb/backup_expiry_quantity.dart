// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupExpiryQuantity({
  /// (Output)
  /// Output only. The backup's position among its backups with the same source cluster and type, by descending chronological order create time (i.e. newest first).
  final pulumi.Input<int?>? retentionCount,

  /// (Output)
  /// Output only. The length of the quantity-based queue, specified by the backup's retention policy.
  final pulumi.Input<int?>? totalRetentionCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionCount': ?retentionCount,
      'totalRetentionCount': ?totalRetentionCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionCount: pulumi.decodeOptionalInput(
        map['retentionCount'],
        pulumi.decodeInt,
      ),
      totalRetentionCount: pulumi.decodeOptionalInput(
        map['totalRetentionCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
