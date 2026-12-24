// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_profile_media_concurrency.dart';
import 'routing_profile_queue_config.dart';

/// Input properties used for looking up and filtering RoutingProfile resources.
class const RoutingProfileState({
  /// ARN of the Routing Profile.
  final pulumi.Input<String?>? arn,

  /// Specifies the default outbound queue for the Routing Profile.
  final pulumi.Input<String?>? defaultOutboundQueueId,

  /// Specifies the description of the Routing Profile.
  final pulumi.Input<String?>? description,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  final pulumi.Input<String?>? instanceId,

  /// One or more `mediaConcurrencies` blocks that specify the channels that agents can handle in the Contact Control Panel (CCP) for this Routing Profile. The `mediaConcurrencies` block is documented below.
  final pulumi.Input<List<RoutingProfileMediaConcurrency>?>? mediaConcurrencies,

  /// Specifies the name of the Routing Profile.
  final pulumi.Input<String?>? name,

  /// One or more `queueConfigs` blocks that specify the inbound queues associated with the routing profile. If no queue is added, the agent only can make outbound calls. The `queueConfigs` block is documented below.
  final pulumi.Input<List<RoutingProfileQueueConfig>?>? queueConfigs,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier for the Routing Profile.
  final pulumi.Input<String?>? routingProfileId,

  /// Tags to apply to the Routing Profile. If configured with a provider
  /// `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'defaultOutboundQueueId': ?defaultOutboundQueueId,
      'description': ?description,
      'instanceId': ?instanceId,
      'mediaConcurrencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoutingProfileMediaConcurrency>,
            List<Map<String, dynamic>>
          >(
            mediaConcurrencies,
            (value) =>
                pulumi.Input.encodeList<
                  RoutingProfileMediaConcurrency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'queueConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoutingProfileQueueConfig>,
            List<Map<String, dynamic>>
          >(
            queueConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  RoutingProfileQueueConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'routingProfileId': ?routingProfileId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      defaultOutboundQueueId: pulumi.decodeOptionalInput(
        map['defaultOutboundQueueId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      mediaConcurrencies: pulumi.decodeOptionalInput(
        map['mediaConcurrencies'],
        (value) => pulumi.decodeObjectList(
          value,
          RoutingProfileMediaConcurrency.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queueConfigs: pulumi.decodeOptionalInput(
        map['queueConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, RoutingProfileQueueConfig.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routingProfileId: pulumi.decodeOptionalInput(
        map['routingProfileId'],
        pulumi.decodeString,
      ),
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
