// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTopicIngestionDataSourceSettingAwsKinese({
  /// AWS role ARN to be used for Federated Identity authentication with
  /// Kinesis. Check the Pub/Sub docs for how to set up this role and the
  /// required permissions that need to be attached to it.
  required final pulumi.Input<String> awsRoleArn,

  /// The Kinesis consumer ARN to used for ingestion in
  /// Enhanced Fan-Out mode. The consumer must be already
  /// created and ready to be used.
  required final pulumi.Input<String> consumerArn,

  /// The GCP service account to be used for Federated Identity authentication
  /// with Kinesis (via a 'AssumeRoleWithWebIdentity' call for the provided
  /// role). The 'awsRoleArn' must be set up with 'accounts.google.com:sub'
  /// equals to this service account number.
  required final pulumi.Input<String> gcpServiceAccount,

  /// The Kinesis stream ARN to ingest data from.
  required final pulumi.Input<String> streamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRoleArn': awsRoleArn,
      'consumerArn': consumerArn,
      'gcpServiceAccount': gcpServiceAccount,
      'streamArn': streamArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRoleArn: pulumi.decodeInput(map['awsRoleArn'], pulumi.decodeString),
      consumerArn: pulumi.decodeInput(map['consumerArn'], pulumi.decodeString),
      gcpServiceAccount: pulumi.decodeInput(
        map['gcpServiceAccount'],
        pulumi.decodeString,
      ),
      streamArn: pulumi.decodeInput(map['streamArn'], pulumi.decodeString),
    );
  }
}
