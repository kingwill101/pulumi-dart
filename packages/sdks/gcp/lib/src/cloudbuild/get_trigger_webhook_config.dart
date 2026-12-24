// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTriggerWebhookConfig({
  /// Resource name for the secret required as a URL parameter.
  required final pulumi.Input<String> secret,

  /// Potential issues with the underlying Pub/Sub subscription configuration.
  /// Only populated on get requests.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secret': secret, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
