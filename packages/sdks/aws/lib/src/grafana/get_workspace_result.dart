// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkspace.
class const GetWorkspaceResult({
  /// Type of account access for the workspace. Valid values are `CURRENT_ACCOUNT` and `ORGANIZATION`. If `ORGANIZATION` is specified, then `organizationalUnits` must also be present.
  final String? accountAccessType,

  /// ARN of the Grafana workspace.
  final String? arn,

  /// Authentication providers for the workspace. Valid values are `AWS_SSO`, `SAML`, or both.
  final List<String>? authenticationProviders,

  /// Creation date of the Grafana workspace.
  final String? createdDate,

  /// Data sources for the workspace.
  final List<String>? dataSources,

  /// Workspace description.
  final String? description,

  /// Endpoint of the Grafana workspace.
  final String? endpoint,

  /// Version of Grafana running on the workspace.
  final String? grafanaVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ID or ARN of the AWS KMS key for encrypting workspace data.
  final String? kmsKeyId,

  /// Last updated date of the Grafana workspace.
  final String? lastUpdatedDate,

  /// Grafana workspace name.
  final String? name,

  /// Notification destinations.
  final List<String>? notificationDestinations,

  /// Role name that the workspace uses to access resources through Amazon Organizations.
  final String? organizationRoleName,

  /// Amazon Organizations organizational units that the workspace is authorized to use data sources from.
  final List<String>? organizationalUnits,

  /// Permission type of the workspace.
  final String? permissionType,
  final String? region,

  /// IAM role ARN that the workspace assumes.
  final String? roleArn,

  /// Status of the SAML configuration.
  final String? samlConfigurationStatus,

  /// AWS CloudFormation stack set name that provisions IAM roles to be used by the workspace.
  final String? stackSetName,

  /// Status of the Grafana workspace.
  final String? status,

  /// Tags assigned to the resource
  final Map<String, String>? tags,
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountAccessType': ?accountAccessType,
      'arn': ?arn,
      'authenticationProviders': ?authenticationProviders,
      'createdDate': ?createdDate,
      'dataSources': ?dataSources,
      'description': ?description,
      'endpoint': ?endpoint,
      'grafanaVersion': ?grafanaVersion,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'lastUpdatedDate': ?lastUpdatedDate,
      'name': ?name,
      'notificationDestinations': ?notificationDestinations,
      'organizationRoleName': ?organizationRoleName,
      'organizationalUnits': ?organizationalUnits,
      'permissionType': ?permissionType,
      'region': ?region,
      'roleArn': ?roleArn,
      'samlConfigurationStatus': ?samlConfigurationStatus,
      'stackSetName': ?stackSetName,
      'status': ?status,
      'tags': ?tags,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountAccessType: pulumi.decodeOptional(
        map['accountAccessType'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      authenticationProviders: pulumi.decodeOptional(
        map['authenticationProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      dataSources: pulumi.decodeOptional(
        map['dataSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      grafanaVersion: pulumi.decodeOptional(
        map['grafanaVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      lastUpdatedDate: pulumi.decodeOptional(
        map['lastUpdatedDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationDestinations: pulumi.decodeOptional(
        map['notificationDestinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organizationRoleName: pulumi.decodeOptional(
        map['organizationRoleName'],
        pulumi.decodeString,
      ),
      organizationalUnits: pulumi.decodeOptional(
        map['organizationalUnits'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissionType: pulumi.decodeOptional(
        map['permissionType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      samlConfigurationStatus: pulumi.decodeOptional(
        map['samlConfigurationStatus'],
        pulumi.decodeString,
      ),
      stackSetName: pulumi.decodeOptional(
        map['stackSetName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
