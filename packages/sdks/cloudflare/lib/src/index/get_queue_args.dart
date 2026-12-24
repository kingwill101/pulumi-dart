// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_queue_get_queue_args_doc}
/// Arguments for getQueue.
/// {@endtemplate}
/// {@macro pulumi_index_get_queue_get_queue_args_doc}
class const GetQueueArgs({
  /// A Resource identifier.
  final pulumi.Input<String?>? accountId,

  /// A Resource identifier.
  required final pulumi.Input<String> queueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'queueId': queueId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
    );
  }
}
