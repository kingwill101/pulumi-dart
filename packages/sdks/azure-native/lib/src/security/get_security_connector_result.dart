import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_environment_data_response.dart';
import 'azure_dev_ops_scope_environment_data_response.dart';
import 'docker_hub_environment_data_response.dart';
import 'gcp_project_environment_data_response.dart';
import 'github_scope_environment_data_response.dart';
import 'gitlab_scope_environment_data_response.dart';
import 'jfrog_environment_data_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSecurityConnector.
class const GetSecurityConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The security connector environment data.
  final dynamic environmentData,

  /// The multi cloud resource's cloud name.
  final String? environmentName,

  /// Entity tag is used for comparing two or more entities from the same requested resource.
  final String? etag,

  /// The multi cloud resource identifier (account id in case of AWS connector, project number in case of GCP connector).
  final String? hierarchyIdentifier,

  /// The date on which the trial period will end, if applicable. Trial period exists for 30 days after upgrading to payed offerings.
  final String? hierarchyIdentifierTrialEndDate,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of the resource
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// A collection of offerings for the security connector.
  final List<dynamic>? offerings,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  /// Typed view of [environmentData].
  GetSecurityConnectorResultEnvironmentDataUnion? get environmentDataValue =>
      pulumi.decodeOptional(
        environmentData,
        GetSecurityConnectorResultEnvironmentDataUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'environmentData': ?environmentData,
      'environmentName': ?environmentName,
      'etag': ?etag,
      'hierarchyIdentifier': ?hierarchyIdentifier,
      'hierarchyIdentifierTrialEndDate': ?hierarchyIdentifierTrialEndDate,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'offerings': ?offerings,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      environmentData: pulumi.decodeOptional(
        map['environmentData'],
        (value) => value,
      ),
      environmentName: pulumi.decodeOptional(
        map['environmentName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      hierarchyIdentifier: pulumi.decodeOptional(
        map['hierarchyIdentifier'],
        pulumi.decodeString,
      ),
      hierarchyIdentifierTrialEndDate: pulumi.decodeOptional(
        map['hierarchyIdentifierTrialEndDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offerings: pulumi.decodeOptional(
        map['offerings'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'environmentType' wire property.
sealed class GetSecurityConnectorResultEnvironmentDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetSecurityConnectorResultEnvironmentDataUnion item => item,
    AwsEnvironmentDataResponse item =>
      GetSecurityConnectorResultEnvironmentDataUnionAsAwsEnvironmentDataResponse(
        item,
      ),
    AzureDevOpsScopeEnvironmentDataResponse item =>
      GetSecurityConnectorResultEnvironmentDataUnionAsAzureDevOpsScopeEnvironmentDataResponse(
        item,
      ),
    DockerHubEnvironmentDataResponse item =>
      GetSecurityConnectorResultEnvironmentDataUnionAsDockerHubEnvironmentDataResponse(
        item,
      ),
    GcpProjectEnvironmentDataResponse item =>
      GetSecurityConnectorResultEnvironmentDataUnionAsGcpProjectEnvironmentDataResponse(
        item,
      ),
    GithubScopeEnvironmentDataResponse item =>
      GetSecurityConnectorResultEnvironmentDataUnionAsGithubScopeEnvironmentDataResponse(
        item,
      ),
    GitlabScopeEnvironmentDataResponse item =>
      GetSecurityConnectorResultEnvironmentDataUnionAsGitlabScopeEnvironmentDataResponse(
        item,
      ),
    JFrogEnvironmentDataResponse item =>
      GetSecurityConnectorResultEnvironmentDataUnionAsJFrogEnvironmentDataResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetSecurityConnectorResultEnvironmentDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetSecurityConnectorResultEnvironmentDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['environmentType']) {
    'AwsAccount' =>
      GetSecurityConnectorResultEnvironmentDataUnionAsAwsEnvironmentDataResponse(
        AwsEnvironmentDataResponse.fromMap(map),
      ),
    'AzureDevOpsScope' =>
      GetSecurityConnectorResultEnvironmentDataUnionAsAzureDevOpsScopeEnvironmentDataResponse(
        AzureDevOpsScopeEnvironmentDataResponse.fromMap(map),
      ),
    'DockerHubOrganization' =>
      GetSecurityConnectorResultEnvironmentDataUnionAsDockerHubEnvironmentDataResponse(
        DockerHubEnvironmentDataResponse.fromMap(map),
      ),
    'GcpProject' =>
      GetSecurityConnectorResultEnvironmentDataUnionAsGcpProjectEnvironmentDataResponse(
        GcpProjectEnvironmentDataResponse.fromMap(map),
      ),
    'GithubScope' =>
      GetSecurityConnectorResultEnvironmentDataUnionAsGithubScopeEnvironmentDataResponse(
        GithubScopeEnvironmentDataResponse.fromMap(map),
      ),
    'GitlabScope' =>
      GetSecurityConnectorResultEnvironmentDataUnionAsGitlabScopeEnvironmentDataResponse(
        GitlabScopeEnvironmentDataResponse.fromMap(map),
      ),
    'JFrogArtifactory' =>
      GetSecurityConnectorResultEnvironmentDataUnionAsJFrogEnvironmentDataResponse(
        JFrogEnvironmentDataResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetSecurityConnectorResultEnvironmentDataUnion discriminator',
    ),
  };
}

final class const GetSecurityConnectorResultEnvironmentDataUnionAsAwsEnvironmentDataResponse(
  final AwsEnvironmentDataResponse value,
) extends GetSecurityConnectorResultEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'AwsAccount',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultEnvironmentDataUnionAsAzureDevOpsScopeEnvironmentDataResponse(
  final AzureDevOpsScopeEnvironmentDataResponse value,
) extends GetSecurityConnectorResultEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'AzureDevOpsScope',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultEnvironmentDataUnionAsDockerHubEnvironmentDataResponse(
  final DockerHubEnvironmentDataResponse value,
) extends GetSecurityConnectorResultEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'DockerHubOrganization',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultEnvironmentDataUnionAsGcpProjectEnvironmentDataResponse(
  final GcpProjectEnvironmentDataResponse value,
) extends GetSecurityConnectorResultEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'GcpProject',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultEnvironmentDataUnionAsGithubScopeEnvironmentDataResponse(
  final GithubScopeEnvironmentDataResponse value,
) extends GetSecurityConnectorResultEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'GithubScope',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultEnvironmentDataUnionAsGitlabScopeEnvironmentDataResponse(
  final GitlabScopeEnvironmentDataResponse value,
) extends GetSecurityConnectorResultEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'GitlabScope',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultEnvironmentDataUnionAsJFrogEnvironmentDataResponse(
  final JFrogEnvironmentDataResponse value,
) extends GetSecurityConnectorResultEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'JFrogArtifactory',
    ...value.toMap(),
  };
}
