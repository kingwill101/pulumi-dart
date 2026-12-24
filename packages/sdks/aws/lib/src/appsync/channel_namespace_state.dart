// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_namespace_handler_configs.dart';
import 'channel_namespace_publish_auth_mode.dart';
import 'channel_namespace_subscribe_auth_mode.dart';

/// Input properties used for looking up and filtering ChannelNamespace resources.
class const ChannelNamespaceState({
  /// Event API ID.
  final pulumi.Input<String?>? apiId,

  /// ARN of the channel namespace.
  final pulumi.Input<String?>? channelNamespaceArn,

  /// Event handler functions that run custom business logic to process published events and subscribe requests.
  final pulumi.Input<String?>? codeHandlers,

  /// Configuration for the `onPublish` and `onSubscribe` handlers. See `handlerConfigs` below.
  final pulumi.Input<ChannelNamespaceHandlerConfigs?>? handlerConfigs,

  /// Name of the channel namespace.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Authorization modes to use for publishing messages on the channel namespace. This configuration overrides the default API authorization configuration. See `publishAuthMode` below.
  final pulumi.Input<List<ChannelNamespacePublishAuthMode>?>? publishAuthModes,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Authorization modes to use for subscribing to messages on the channel namespace. This configuration overrides the default API authorization configuration. See `subscribeAuthMode` below.
  final pulumi.Input<List<ChannelNamespaceSubscribeAuthMode>?>?
  subscribeAuthModes,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': ?apiId,
      'channelNamespaceArn': ?channelNamespaceArn,
      'codeHandlers': ?codeHandlers,
      'handlerConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelNamespaceHandlerConfigs,
            Map<String, dynamic>
          >(handlerConfigs, (value) => value.toMap()),
      'name': ?name,
      'publishAuthModes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelNamespacePublishAuthMode>,
            List<Map<String, dynamic>>
          >(
            publishAuthModes,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelNamespacePublishAuthMode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'subscribeAuthModes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelNamespaceSubscribeAuthMode>,
            List<Map<String, dynamic>>
          >(
            subscribeAuthModes,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelNamespaceSubscribeAuthMode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeOptionalInput(map['apiId'], pulumi.decodeString),
      channelNamespaceArn: pulumi.decodeOptionalInput(
        map['channelNamespaceArn'],
        pulumi.decodeString,
      ),
      codeHandlers: pulumi.decodeOptionalInput(
        map['codeHandlers'],
        pulumi.decodeString,
      ),
      handlerConfigs: pulumi.decodeOptionalObjectInput(
        map['handlerConfigs'],
        ChannelNamespaceHandlerConfigs.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publishAuthModes: pulumi.decodeOptionalInput(
        map['publishAuthModes'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelNamespacePublishAuthMode.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subscribeAuthModes: pulumi.decodeOptionalInput(
        map['subscribeAuthModes'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelNamespaceSubscribeAuthMode.fromMap,
        ),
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
