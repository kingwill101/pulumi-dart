// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'webhook_client_config_patch.dart';
import 'webhook_throttle_config_patch.dart';

/// Webhook holds the configuration of the webhook
class const WebhookPatch({
  /// ClientConfig holds the connection parameters for the webhook required
  final pulumi.Input<WebhookClientConfigPatch?>? clientConfig,

  /// Throttle holds the options for throttling the webhook
  final pulumi.Input<WebhookThrottleConfigPatch?>? throttle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WebhookClientConfigPatch,
            Map<String, dynamic>
          >(clientConfig, (value) => value.toMap()),
      'throttle':
          ?pulumi.Input.mapOptionalInputValue<
            WebhookThrottleConfigPatch,
            Map<String, dynamic>
          >(throttle, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientConfig: pulumi.decodeOptionalObjectInput(
        map['clientConfig'],
        WebhookClientConfigPatch.fromMap,
      ),
      throttle: pulumi.decodeOptionalObjectInput(
        map['throttle'],
        WebhookThrottleConfigPatch.fromMap,
      ),
    );
  }
}
