// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering DataConnectorAwsS3 resources.
class const DataConnectorAwsS3State({
  /// The ARN of the AWS role, which is connected to this AWS CloudTrail Data Connector. See the [Azure document](https://docs.microsoft.com/azure/sentinel/connect-aws?tabs=s3#create-an-aws-assumed-role-and-grant-access-to-the-aws-sentinel-account) for details.
  final pulumi.Input<String?>? awsRoleArn,

  /// The name of the Log Analytics table that will store the ingested data.
  final pulumi.Input<String?>? destinationTable,

  /// The ID of the Log Analytics Workspace that this AWS S3 Data Connector resides in. Changing this forces a new AWS S3 Data Connector to be created.
  final pulumi.Input<String?>? logAnalyticsWorkspaceId,

  /// The name which should be used for this AWS S3 Data Connector. Changing this forces a new AWS S3 Data Connector to be created.
  final pulumi.Input<String?>? name,

  /// Specifies a list of AWS SQS urls for the AWS S3 Data Connector.
  final pulumi.Input<List<String>?>? sqsUrls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRoleArn': ?awsRoleArn,
      'destinationTable': ?destinationTable,
      'logAnalyticsWorkspaceId': ?logAnalyticsWorkspaceId,
      'name': ?name,
      'sqsUrls': ?sqsUrls,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRoleArn: pulumi.decodeOptionalInput(
        map['awsRoleArn'],
        pulumi.decodeString,
      ),
      destinationTable: pulumi.decodeOptionalInput(
        map['destinationTable'],
        pulumi.decodeString,
      ),
      logAnalyticsWorkspaceId: pulumi.decodeOptionalInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sqsUrls: pulumi.decodeOptionalInput(
        map['sqsUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
