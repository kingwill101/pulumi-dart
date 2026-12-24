// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_profile_media_concurrency.dart';
import 'routing_profile_queue_config.dart';

/// {@template pulumi_connect_routing_profile_routing_profile_args_doc}
/// The set of arguments for RoutingProfile.
/// {@endtemplate}
/// {@macro pulumi_connect_routing_profile_routing_profile_args_doc}
class const RoutingProfileArgs({
  /// Specifies the default outbound queue for the Routing Profile.
  required final pulumi.Input<String> defaultOutboundQueueId,

  /// Specifies the description of the Routing Profile.
  required final pulumi.Input<String> description,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  required final pulumi.Input<String> instanceId,

  /// One or more `mediaConcurrencies` blocks that specify the channels that agents can handle in the Contact Control Panel (CCP) for this Routing Profile. The `mediaConcurrencies` block is documented below.
  required final pulumi.Input<List<RoutingProfileMediaConcurrency>>
  mediaConcurrencies,

  /// Specifies the name of the Routing Profile.
  final pulumi.Input<String?>? name,

  /// One or more `queueConfigs` blocks that specify the inbound queues associated with the routing profile. If no queue is added, the agent only can make outbound calls. The `queueConfigs` block is documented below.
  final pulumi.Input<List<RoutingProfileQueueConfig>?>? queueConfigs,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tags to apply to the Routing Profile. If configured with a provider
  /// `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultOutboundQueueId': defaultOutboundQueueId,
      'description': description,
      'instanceId': instanceId,
      'mediaConcurrencies':
          pulumi.Input.mapInputValue<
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
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultOutboundQueueId: pulumi.decodeInput(
        map['defaultOutboundQueueId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      mediaConcurrencies: pulumi.decodeInput(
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
