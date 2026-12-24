// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_cloud_trail_data_connector_data_types.dart';

/// {@template pulumi_securityinsights_aws_cloud_trail_data_connector_args_doc}
/// The set of arguments for AwsCloudTrailDataConnector.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_aws_cloud_trail_data_connector_args_doc}
class const AwsCloudTrailDataConnectorArgs({
  /// The Aws Role Arn (with CloudTrailReadOnly policy) that is used to access the Aws account.
  final pulumi.Input<String?>? awsRoleArn,

  /// Connector ID
  final pulumi.Input<String?>? dataConnectorId,

  /// The available data types for the connector.
  required final pulumi.Input<AwsCloudTrailDataConnectorDataTypes> dataTypes,

  /// The kind of the data connector
  /// Expected value is 'AmazonWebServicesCloudTrail'.
  required final pulumi.Input<String> kind,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRoleArn': ?awsRoleArn,
      'dataConnectorId': ?dataConnectorId,
      'dataTypes':
          pulumi.Input.mapInputValue<
            AwsCloudTrailDataConnectorDataTypes,
            Map<String, dynamic>
          >(dataTypes, (value) => value.toMap()),
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRoleArn: pulumi.decodeOptionalInput(
        map['awsRoleArn'],
        pulumi.decodeString,
      ),
      dataConnectorId: pulumi.decodeOptionalInput(
        map['dataConnectorId'],
        pulumi.decodeString,
      ),
      dataTypes: pulumi.decodeObjectInput(
        map['dataTypes'],
        AwsCloudTrailDataConnectorDataTypes.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
