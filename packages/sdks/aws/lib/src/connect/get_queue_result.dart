// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_queue_outbound_caller_config.dart';

/// Result data returned by getQueue.
class const GetQueueResult({
  /// ARN of the Queue.
  final String? arn,

  /// Description of the Queue.
  final String? description,

  /// Specifies the identifier of the Hours of Operation.
  final String? hoursOfOperationId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,

  /// Maximum number of contacts that can be in the queue before it is considered full. Minimum value of 0.
  final int? maxContacts,
  final String? name,

  /// A block that defines the outbound caller ID name, number, and outbound whisper flow. The Outbound Caller Config block is documented below.
  final List<GetQueueOutboundCallerConfig>? outboundCallerConfigs,

  /// Identifier for the Queue.
  final String? queueId,
  final String? region,

  /// Description of the Queue. Values are `ENABLED` or `DISABLED`.
  final String? status,

  /// Map of tags assigned to the Queue.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'hoursOfOperationId': ?hoursOfOperationId,
      'id': ?id,
      'instanceId': ?instanceId,
      'maxContacts': ?maxContacts,
      'name': ?name,
      'outboundCallerConfigs': ?switch (outboundCallerConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetQueueOutboundCallerConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'queueId': ?queueId,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      hoursOfOperationId: pulumi.decodeOptional(
        map['hoursOfOperationId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      maxContacts: pulumi.decodeOptional(map['maxContacts'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundCallerConfigs: pulumi.decodeOptional(
        map['outboundCallerConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetQueueOutboundCallerConfig.fromMap,
        ),
      ),
      queueId: pulumi.decodeOptional(map['queueId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
