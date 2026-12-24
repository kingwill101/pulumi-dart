// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sentinel_data_connector_aws_cloud_trail_data_connector_aws_cloud_trail_args_doc}
/// The set of arguments for DataConnectorAwsCloudTrail.
/// {@endtemplate}
/// {@macro pulumi_sentinel_data_connector_aws_cloud_trail_data_connector_aws_cloud_trail_args_doc}
class const DataConnectorAwsCloudTrailArgs({
  /// The ARN of the AWS CloudTrail role, which is connected to this AWS CloudTrail Data Connector.
  required final pulumi.Input<String> awsRoleArn,

  /// The ID of the Log Analytics Workspace that this AWS CloudTrail Data Connector resides in. Changing this forces a new AWS CloudTrail Data Connector to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The name which should be used for this AWS CloudTrail Data Connector. Changing this forces a new AWS CloudTrail Data Connector to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRoleArn': awsRoleArn,
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRoleArn: pulumi.decodeInput(map['awsRoleArn'], pulumi.decodeString),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
