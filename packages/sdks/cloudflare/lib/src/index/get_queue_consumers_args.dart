// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_queue_consumers_get_queue_consumers_args_doc}
/// Arguments for getQueueConsumers.
/// {@endtemplate}
/// {@macro pulumi_index_get_queue_consumers_get_queue_consumers_args_doc}
class const GetQueueConsumersArgs({
  /// A Resource identifier.
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// A Resource identifier.
  required final pulumi.Input<String> queueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'queueId': queueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      queueId: pulumi.decodeInput(map['queueId'], pulumi.decodeString),
    );
  }
}
