// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_namespace_handler_configs.dart';
import 'channel_namespace_publish_auth_mode.dart';
import 'channel_namespace_subscribe_auth_mode.dart';

/// {@template pulumi_appsync_channel_namespace_channel_namespace_args_doc}
/// The set of arguments for ChannelNamespace.
/// {@endtemplate}
/// {@macro pulumi_appsync_channel_namespace_channel_namespace_args_doc}
class const ChannelNamespaceArgs({
  /// Event API ID.
  required final pulumi.Input<String> apiId,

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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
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
    );
  }
}
