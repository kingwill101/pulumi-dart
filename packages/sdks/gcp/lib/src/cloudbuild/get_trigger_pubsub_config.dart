// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTriggerPubsubConfig({
  /// Service account that will make the push request.
  required final pulumi.Input<String> serviceAccountEmail,

  /// Potential issues with the underlying Pub/Sub subscription configuration.
  /// Only populated on get requests.
  required final pulumi.Input<String> state,

  /// Output only. Name of the subscription.
  required final pulumi.Input<String> subscription,

  /// The name of the topic from which this subscription is receiving messages.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceAccountEmail': serviceAccountEmail,
      'state': state,
      'subscription': subscription,
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      subscription: pulumi.decodeInput(
        map['subscription'],
        pulumi.decodeString,
      ),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
