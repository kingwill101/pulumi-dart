// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_namespace_handler_configs_on_publish.dart';
import 'channel_namespace_handler_configs_on_subscribe.dart';

class const ChannelNamespaceHandlerConfigs({
  /// Handler configuration for published events. See `onPublish` below.
  final pulumi.Input<ChannelNamespaceHandlerConfigsOnPublish?>? onPublish,

  /// Handler configuration for subscribe requests. See `onSubscribe` below.
  final pulumi.Input<ChannelNamespaceHandlerConfigsOnSubscribe?>? onSubscribe,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onPublish':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelNamespaceHandlerConfigsOnPublish,
            Map<String, dynamic>
          >(onPublish, (value) => value.toMap()),
      'onSubscribe':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelNamespaceHandlerConfigsOnSubscribe,
            Map<String, dynamic>
          >(onSubscribe, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onPublish: pulumi.decodeOptionalObjectInput(
        map['onPublish'],
        ChannelNamespaceHandlerConfigsOnPublish.fromMap,
      ),
      onSubscribe: pulumi.decodeOptionalObjectInput(
        map['onSubscribe'],
        ChannelNamespaceHandlerConfigsOnSubscribe.fromMap,
      ),
    );
  }
}
