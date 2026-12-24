// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workspace_network_access_control.dart';
import 'workspace_vpc_configuration.dart';

/// Input properties used for looking up and filtering Workspace resources.
class const WorkspaceState({
  /// Type of account access for the workspace. Valid values are `CURRENT_ACCOUNT` and `ORGANIZATION`. If `ORGANIZATION` is specified, then `organizationalUnits` must also be present.
  final pulumi.Input<String?>? accountAccessType,

  /// ARN of the Grafana workspace.
  final pulumi.Input<String?>? arn,

  /// Authentication providers for the workspace. Valid values are `AWS_SSO`, `SAML`, or both.
  final pulumi.Input<List<String>?>? authenticationProviders,

  /// Configuration string for the workspace that you create. For more information about the format and configuration options available, see [Working in your Grafana workspace](https://docs.aws.amazon.com/grafana/latest/userguide/AMG-configure-workspace.html).
  final pulumi.Input<String?>? configuration,

  /// Data sources for the workspace. Valid values are `AMAZON_OPENSEARCH_SERVICE`, `ATHENA`, `CLOUDWATCH`, `PROMETHEUS`, `REDSHIFT`, `SITEWISE`, `TIMESTREAM`, `TWINMAKER`, `XRAY`
  final pulumi.Input<List<String>?>? dataSources,

  /// Workspace description.
  final pulumi.Input<String?>? description,

  /// Endpoint of the Grafana workspace.
  final pulumi.Input<String?>? endpoint,

  /// Version of Grafana to support in the new workspace. Supported values are `9.4`, `10.4`, `12.4` and `13.2`. If not specified, defaults to the latest version.
  final pulumi.Input<String?>? grafanaVersion,

  /// ARN of the AWS KMS key for encrypting workspace data.
  final pulumi.Input<String?>? kmsKeyId,

  /// Grafana workspace name.
  final pulumi.Input<String?>? name,

  /// Configuration for network access to your workspace. See `networkAccessControl` Block below.
  final pulumi.Input<WorkspaceNetworkAccessControl?>? networkAccessControl,

  /// Notification destinations. If a data source is specified here, Amazon Managed Grafana will create IAM roles and permissions needed to use these destinations. Must be set to `SNS`.
  final pulumi.Input<List<String>?>? notificationDestinations,

  /// Role name that the workspace uses to access resources through Amazon Organizations.
  final pulumi.Input<String?>? organizationRoleName,

  /// Amazon Organizations organizational units that the workspace is authorized to use data sources from.
  final pulumi.Input<List<String>?>? organizationalUnits,

  /// Permission type of the workspace. If `SERVICE_MANAGED` is specified, the IAM roles and IAM policy attachments are generated automatically. If `CUSTOMER_MANAGED` is specified, the IAM roles and IAM policy attachments will not be created.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? permissionType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IAM role ARN that the workspace assumes.
  final pulumi.Input<String?>? roleArn,

  /// Status of the SAML configuration.
  final pulumi.Input<String?>? samlConfigurationStatus,

  /// AWS CloudFormation stack set name that provisions IAM roles to be used by the workspace.
  final pulumi.Input<String?>? stackSetName,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration settings for an Amazon VPC that contains data sources for your Grafana workspace to connect to. See `vpcConfiguration` Block below.
  final pulumi.Input<WorkspaceVpcConfiguration?>? vpcConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountAccessType': ?accountAccessType,
      'arn': ?arn,
      'authenticationProviders': ?authenticationProviders,
      'configuration': ?configuration,
      'dataSources': ?dataSources,
      'description': ?description,
      'endpoint': ?endpoint,
      'grafanaVersion': ?grafanaVersion,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'networkAccessControl':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceNetworkAccessControl,
            Map<String, dynamic>
          >(networkAccessControl, (value) => value.toMap()),
      'notificationDestinations': ?notificationDestinations,
      'organizationRoleName': ?organizationRoleName,
      'organizationalUnits': ?organizationalUnits,
      'permissionType': ?permissionType,
      'region': ?region,
      'roleArn': ?roleArn,
      'samlConfigurationStatus': ?samlConfigurationStatus,
      'stackSetName': ?stackSetName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WorkspaceVpcConfiguration,
            Map<String, dynamic>
          >(vpcConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountAccessType: pulumi.decodeOptionalInput(
        map['accountAccessType'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      authenticationProviders: pulumi.decodeOptionalInput(
        map['authenticationProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      configuration: pulumi.decodeOptionalInput(
        map['configuration'],
        pulumi.decodeString,
      ),
      dataSources: pulumi.decodeOptionalInput(
        map['dataSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      grafanaVersion: pulumi.decodeOptionalInput(
        map['grafanaVersion'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkAccessControl: pulumi.decodeOptionalObjectInput(
        map['networkAccessControl'],
        WorkspaceNetworkAccessControl.fromMap,
      ),
      notificationDestinations: pulumi.decodeOptionalInput(
        map['notificationDestinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organizationRoleName: pulumi.decodeOptionalInput(
        map['organizationRoleName'],
        pulumi.decodeString,
      ),
      organizationalUnits: pulumi.decodeOptionalInput(
        map['organizationalUnits'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissionType: pulumi.decodeOptionalInput(
        map['permissionType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      samlConfigurationStatus: pulumi.decodeOptionalInput(
        map['samlConfigurationStatus'],
        pulumi.decodeString,
      ),
      stackSetName: pulumi.decodeOptionalInput(
        map['stackSetName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpcConfiguration'],
        WorkspaceVpcConfiguration.fromMap,
      ),
    );
  }
}
