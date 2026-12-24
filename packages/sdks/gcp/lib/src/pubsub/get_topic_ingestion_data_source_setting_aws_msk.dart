// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTopicIngestionDataSourceSettingAwsMsk({
  /// AWS role ARN to be used for Federated Identity authentication with
  /// MSK. Check the Pub/Sub docs for how to set up this role and the
  /// required permissions that need to be attached to it.
  required final pulumi.Input<String> awsRoleArn,

  /// ARN that uniquely identifies the MSK cluster.
  required final pulumi.Input<String> clusterArn,

  /// The GCP service account to be used for Federated Identity authentication
  /// with MSK (via a 'AssumeRoleWithWebIdentity' call for the provided
  /// role). The 'awsRoleArn' must be set up with 'accounts.google.com:sub'
  /// equals to this service account number.
  required final pulumi.Input<String> gcpServiceAccount,

  /// The name of the MSK topic that Pub/Sub will import from.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRoleArn': awsRoleArn,
      'clusterArn': clusterArn,
      'gcpServiceAccount': gcpServiceAccount,
      'topic': topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRoleArn: pulumi.decodeInput(map['awsRoleArn'], pulumi.decodeString),
      clusterArn: pulumi.decodeInput(map['clusterArn'], pulumi.decodeString),
      gcpServiceAccount: pulumi.decodeInput(
        map['gcpServiceAccount'],
        pulumi.decodeString,
      ),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
