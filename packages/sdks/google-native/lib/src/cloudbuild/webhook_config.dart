// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'webhook_config_state.dart';

/// WebhookConfig describes the configuration of a trigger that creates a build whenever a webhook is sent to a trigger's webhook URL.
class const WebhookConfig({
  /// Resource name for the secret required as a URL parameter.
  required final pulumi.Input<String> secret,

  /// Potential issues with the underlying Pub/Sub subscription configuration. Only populated on get requests.
  final pulumi.Input<WebhookConfigState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secret': secret,
      'state': ?pulumi.Input.mapOptionalInputValue<WebhookConfigState, String>(
        state,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        WebhookConfigState.fromValue,
      ),
    );
  }
}
