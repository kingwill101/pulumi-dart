// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_routing_profile_media_concurrency.dart';
import 'get_routing_profile_queue_config.dart';

/// Result data returned by getRoutingProfile.
class const GetRoutingProfileResult({
  /// ARN of the Routing Profile.
  final String? arn,

  /// Specifies the default outbound queue for the Routing Profile.
  final String? defaultOutboundQueueId,

  /// Description of the Routing Profile.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,

  /// One or more `mediaConcurrencies` blocks that specify the channels that agents can handle in the Contact Control Panel (CCP) for this Routing Profile. The `mediaConcurrencies` block is documented below.
  final List<GetRoutingProfileMediaConcurrency>? mediaConcurrencies,
  final String? name,

  /// One or more `queueConfigs` blocks that specify the inbound queues associated with the routing profile. If no queue is added, the agent only can make outbound calls. The `queueConfigs` block is documented below.
  final List<GetRoutingProfileQueueConfig>? queueConfigs,
  final String? region,
  final String? routingProfileId,

  /// Map of tags to assign to the Routing Profile.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'defaultOutboundQueueId': ?defaultOutboundQueueId,
      'description': ?description,
      'id': ?id,
      'instanceId': ?instanceId,
      'mediaConcurrencies': ?switch (mediaConcurrencies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRoutingProfileMediaConcurrency,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'queueConfigs': ?switch (queueConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRoutingProfileQueueConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'routingProfileId': ?routingProfileId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      defaultOutboundQueueId: pulumi.decodeOptional(
        map['defaultOutboundQueueId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      mediaConcurrencies: pulumi.decodeOptional(
        map['mediaConcurrencies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoutingProfileMediaConcurrency.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      queueConfigs: pulumi.decodeOptional(
        map['queueConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRoutingProfileQueueConfig.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routingProfileId: pulumi.decodeOptional(
        map['routingProfileId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
