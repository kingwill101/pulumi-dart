// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicIngestionDataSourceSettingsConfluentCloud({
  /// The Confluent Cloud bootstrap server. The format is url:port.
  required final pulumi.Input<String> bootstrapServer,

  /// The Confluent Cloud cluster ID.
  final pulumi.Input<String?>? clusterId,

  /// The GCP service account to be used for Federated Identity authentication
  /// with Confluent Cloud.
  required final pulumi.Input<String> gcpServiceAccount,

  /// Identity pool ID to be used for Federated Identity authentication with Confluent Cloud.
  required final pulumi.Input<String> identityPoolId,

  /// Name of the Confluent Cloud topic that Pub/Sub will import from.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootstrapServer': bootstrapServer,
      'clusterId': ?clusterId,
      'gcpServiceAccount': gcpServiceAccount,
      'identityPoolId': identityPoolId,
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootstrapServer: pulumi.decodeInput(
        map['bootstrapServer'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      gcpServiceAccount: pulumi.decodeInput(
        map['gcpServiceAccount'],
        pulumi.decodeString,
      ),
      identityPoolId: pulumi.decodeInput(
        map['identityPoolId'],
        pulumi.decodeString,
      ),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
