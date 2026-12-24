import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listAgentPoolQueueStatus.
class const ListAgentPoolQueueStatusResult({
  /// The number of pending runs in the queue
  final int? count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(count: pulumi.decodeOptional(map['count'], pulumi.decodeInt));
  }
}
