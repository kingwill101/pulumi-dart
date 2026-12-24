// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_namespace_handler_configs_on_publish_integration.dart';

class const ChannelNamespaceHandlerConfigsOnPublish({
  /// Behavior for the handler. Valid values: `CODE`, `DIRECT`.
  required final pulumi.Input<String> behavior,

  /// Integration data source configuration for the handler. See `integration` below.
  required final pulumi.Input<
    ChannelNamespaceHandlerConfigsOnPublishIntegration
  >
  integration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behavior': behavior,
      'integration':
          pulumi.Input.mapInputValue<
            ChannelNamespaceHandlerConfigsOnPublishIntegration,
            Map<String, dynamic>
          >(integration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeInput(map['behavior'], pulumi.decodeString),
      integration: pulumi.decodeObjectInput(
        map['integration'],
        ChannelNamespaceHandlerConfigsOnPublishIntegration.fromMap,
      ),
    );
  }
}
