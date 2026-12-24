// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_queue_consumers_result.dart';

/// Result data returned by getQueueConsumers.
class const GetQueueConsumersInvokeResult({
  /// A Resource identifier.
  final String? accountId,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// A Resource identifier.
  final String? queueId,

  /// The items returned by the data source
  final List<GetQueueConsumersResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'queueId': ?queueId,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetQueueConsumersResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      queueId: pulumi.decodeOptional(map['queueId'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetQueueConsumersResult.fromMap),
      ),
    );
  }
}
