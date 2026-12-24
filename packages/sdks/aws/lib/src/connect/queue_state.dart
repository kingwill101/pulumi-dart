// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'queue_outbound_caller_config.dart';

/// Input properties used for looking up and filtering Queue resources.
class const QueueState({
  /// ARN of the Queue.
  final pulumi.Input<String?>? arn,

  /// Specifies the description of the Queue.
  final pulumi.Input<String?>? description,

  /// Specifies the identifier of the Hours of Operation.
  final pulumi.Input<String?>? hoursOfOperationId,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  final pulumi.Input<String?>? instanceId,

  /// Specifies the maximum number of contacts that can be in the queue before it is considered full. Minimum value of 0.
  final pulumi.Input<int?>? maxContacts,

  /// Specifies the name of the Queue.
  final pulumi.Input<String?>? name,

  /// A block that defines the outbound caller ID name, number, and outbound whisper flow. The Outbound Caller Config block is documented below.
  final pulumi.Input<QueueOutboundCallerConfig?>? outboundCallerConfig,

  /// The identifier for the Queue.
  final pulumi.Input<String?>? queueId,

  /// Specifies a list of quick connects IDs that determine the quick connects available to agents who are working the queue.
  final pulumi.Input<List<String>?>? quickConnectIds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies the description of the Queue. Valid values are `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? status,

  /// Tags to apply to the Queue. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'hoursOfOperationId': ?hoursOfOperationId,
      'instanceId': ?instanceId,
      'maxContacts': ?maxContacts,
      'name': ?name,
      'outboundCallerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            QueueOutboundCallerConfig,
            Map<String, dynamic>
          >(outboundCallerConfig, (value) => value.toMap()),
      'queueId': ?queueId,
      'quickConnectIds': ?quickConnectIds,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hoursOfOperationId: pulumi.decodeOptionalInput(
        map['hoursOfOperationId'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      maxContacts: pulumi.decodeOptionalInput(
        map['maxContacts'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outboundCallerConfig: pulumi.decodeOptionalObjectInput(
        map['outboundCallerConfig'],
        QueueOutboundCallerConfig.fromMap,
      ),
      queueId: pulumi.decodeOptionalInput(map['queueId'], pulumi.decodeString),
      quickConnectIds: pulumi.decodeOptionalInput(
        map['quickConnectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
