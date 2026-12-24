// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pubsub_config_state.dart';

/// PubsubConfig describes the configuration of a trigger that creates a build whenever a Pub/Sub message is published.
class const PubsubConfig({
  /// Service account that will make the push request.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// Potential issues with the underlying Pub/Sub subscription configuration. Only populated on get requests.
  final pulumi.Input<PubsubConfigState?>? state,

  /// The name of the topic from which this subscription is receiving messages. Format is `projects/{project}/topics/{topic}`.
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serviceAccountEmail': ?serviceAccountEmail,
      'state': ?pulumi.Input.mapOptionalInputValue<PubsubConfigState, String>(
        state,
        (value) => value.wireValue,
      ),
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        PubsubConfigState.fromValue,
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
    );
  }
}
