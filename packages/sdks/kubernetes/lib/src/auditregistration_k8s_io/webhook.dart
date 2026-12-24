// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'webhook_client_config.dart';
import 'webhook_throttle_config.dart';

/// Webhook holds the configuration of the webhook
class const Webhook({
  /// ClientConfig holds the connection parameters for the webhook required
  required final pulumi.Input<WebhookClientConfig> clientConfig,

  /// Throttle holds the options for throttling the webhook
  final pulumi.Input<WebhookThrottleConfig?>? throttle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientConfig':
          pulumi.Input.mapInputValue<WebhookClientConfig, Map<String, dynamic>>(
            clientConfig,
            (value) => value.toMap(),
          ),
      'throttle':
          ?pulumi.Input.mapOptionalInputValue<
            WebhookThrottleConfig,
            Map<String, dynamic>
          >(throttle, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientConfig: pulumi.decodeObjectInput(
        map['clientConfig'],
        WebhookClientConfig.fromMap,
      ),
      throttle: pulumi.decodeOptionalObjectInput(
        map['throttle'],
        WebhookThrottleConfig.fromMap,
      ),
    );
  }
}
