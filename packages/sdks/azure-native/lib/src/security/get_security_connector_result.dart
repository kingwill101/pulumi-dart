import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_environment_data_response.dart';
import 'azure_dev_ops_scope_environment_data_response.dart';
import 'cspm_monitor_aws_offering_response.dart';
import 'cspm_monitor_azure_dev_ops_offering_response.dart';
import 'cspm_monitor_docker_hub_offering_response.dart';
import 'cspm_monitor_gcp_offering_response.dart';
import 'cspm_monitor_git_lab_offering_response.dart';
import 'cspm_monitor_github_offering_response.dart';
import 'cspm_monitor_jfrog_offering_response.dart';
import 'defender_cspm_aws_offering_response.dart';
import 'defender_cspm_docker_hub_offering_response.dart';
import 'defender_cspm_gcp_offering_response.dart';
import 'defender_cspm_jfrog_offering_response.dart';
import 'defender_fo_databases_aws_offering_response.dart';
import 'defender_for_containers_aws_offering_response.dart';
import 'defender_for_containers_docker_hub_offering_response.dart';
import 'defender_for_containers_gcp_offering_response.dart';
import 'defender_for_containers_jfrog_offering_response.dart';
import 'defender_for_databases_gcp_offering_response.dart';
import 'defender_for_servers_aws_offering_response.dart';
import 'defender_for_servers_gcp_offering_response.dart';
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

  /// Typed view of [offerings].
  List<GetSecurityConnectorResultOfferingsUnion>? get offeringsValue =>
      pulumi.decodeOptional<List<GetSecurityConnectorResultOfferingsUnion>>(
        offerings,
        (items) => pulumi.decodeList<GetSecurityConnectorResultOfferingsUnion>(
          items,
          GetSecurityConnectorResultOfferingsUnion.fromValue,
        ),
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

/// Typed variants selected by the 'offeringType' wire property.
sealed class GetSecurityConnectorResultOfferingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetSecurityConnectorResultOfferingsUnion item => item,
    CspmMonitorAwsOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorAwsOfferingResponse(
        item,
      ),
    CspmMonitorAzureDevOpsOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorAzureDevOpsOfferingResponse(
        item,
      ),
    CspmMonitorDockerHubOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorDockerHubOfferingResponse(
        item,
      ),
    CspmMonitorGcpOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorGcpOfferingResponse(
        item,
      ),
    CspmMonitorGitLabOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorGitLabOfferingResponse(
        item,
      ),
    CspmMonitorGithubOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorGithubOfferingResponse(
        item,
      ),
    CspmMonitorJFrogOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorJFrogOfferingResponse(
        item,
      ),
    DefenderCspmAwsOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderCspmAwsOfferingResponse(
        item,
      ),
    DefenderCspmDockerHubOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderCspmDockerHubOfferingResponse(
        item,
      ),
    DefenderCspmGcpOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderCspmGcpOfferingResponse(
        item,
      ),
    DefenderCspmJFrogOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderCspmJFrogOfferingResponse(
        item,
      ),
    DefenderForContainersAwsOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersAwsOfferingResponse(
        item,
      ),
    DefenderForContainersDockerHubOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersDockerHubOfferingResponse(
        item,
      ),
    DefenderForContainersGcpOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersGcpOfferingResponse(
        item,
      ),
    DefenderForContainersJFrogOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersJFrogOfferingResponse(
        item,
      ),
    DefenderFoDatabasesAwsOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderFoDatabasesAwsOfferingResponse(
        item,
      ),
    DefenderForDatabasesGcpOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForDatabasesGcpOfferingResponse(
        item,
      ),
    DefenderForServersAwsOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForServersAwsOfferingResponse(
        item,
      ),
    DefenderForServersGcpOfferingResponse item =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForServersGcpOfferingResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetSecurityConnectorResultOfferingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetSecurityConnectorResultOfferingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['offeringType']) {
    'CspmMonitorAws' =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorAwsOfferingResponse(
        CspmMonitorAwsOfferingResponse.fromMap(map),
      ),
    'CspmMonitorAzureDevOps' =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorAzureDevOpsOfferingResponse(
        CspmMonitorAzureDevOpsOfferingResponse.fromMap(map),
      ),
    'CspmMonitorDockerHub' =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorDockerHubOfferingResponse(
        CspmMonitorDockerHubOfferingResponse.fromMap(map),
      ),
    'CspmMonitorGcp' =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorGcpOfferingResponse(
        CspmMonitorGcpOfferingResponse.fromMap(map),
      ),
    'CspmMonitorGitLab' =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorGitLabOfferingResponse(
        CspmMonitorGitLabOfferingResponse.fromMap(map),
      ),
    'CspmMonitorGithub' =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorGithubOfferingResponse(
        CspmMonitorGithubOfferingResponse.fromMap(map),
      ),
    'CspmMonitorJFrog' =>
      GetSecurityConnectorResultOfferingsUnionAsCspmMonitorJFrogOfferingResponse(
        CspmMonitorJFrogOfferingResponse.fromMap(map),
      ),
    'DefenderCspmAws' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderCspmAwsOfferingResponse(
        DefenderCspmAwsOfferingResponse.fromMap(map),
      ),
    'DefenderCspmDockerHub' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderCspmDockerHubOfferingResponse(
        DefenderCspmDockerHubOfferingResponse.fromMap(map),
      ),
    'DefenderCspmGcp' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderCspmGcpOfferingResponse(
        DefenderCspmGcpOfferingResponse.fromMap(map),
      ),
    'DefenderCspmJFrog' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderCspmJFrogOfferingResponse(
        DefenderCspmJFrogOfferingResponse.fromMap(map),
      ),
    'DefenderForContainersAws' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersAwsOfferingResponse(
        DefenderForContainersAwsOfferingResponse.fromMap(map),
      ),
    'DefenderForContainersDockerHub' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersDockerHubOfferingResponse(
        DefenderForContainersDockerHubOfferingResponse.fromMap(map),
      ),
    'DefenderForContainersGcp' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersGcpOfferingResponse(
        DefenderForContainersGcpOfferingResponse.fromMap(map),
      ),
    'DefenderForContainersJFrog' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersJFrogOfferingResponse(
        DefenderForContainersJFrogOfferingResponse.fromMap(map),
      ),
    'DefenderForDatabasesAws' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderFoDatabasesAwsOfferingResponse(
        DefenderFoDatabasesAwsOfferingResponse.fromMap(map),
      ),
    'DefenderForDatabasesGcp' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForDatabasesGcpOfferingResponse(
        DefenderForDatabasesGcpOfferingResponse.fromMap(map),
      ),
    'DefenderForServersAws' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForServersAwsOfferingResponse(
        DefenderForServersAwsOfferingResponse.fromMap(map),
      ),
    'DefenderForServersGcp' =>
      GetSecurityConnectorResultOfferingsUnionAsDefenderForServersGcpOfferingResponse(
        DefenderForServersGcpOfferingResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetSecurityConnectorResultOfferingsUnion discriminator',
    ),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsCspmMonitorAwsOfferingResponse(
  final CspmMonitorAwsOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorAws',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsCspmMonitorAzureDevOpsOfferingResponse(
  final CspmMonitorAzureDevOpsOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorAzureDevOps',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsCspmMonitorDockerHubOfferingResponse(
  final CspmMonitorDockerHubOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorDockerHub',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsCspmMonitorGcpOfferingResponse(
  final CspmMonitorGcpOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorGcp',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsCspmMonitorGitLabOfferingResponse(
  final CspmMonitorGitLabOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorGitLab',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsCspmMonitorGithubOfferingResponse(
  final CspmMonitorGithubOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorGithub',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsCspmMonitorJFrogOfferingResponse(
  final CspmMonitorJFrogOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorJFrog',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderCspmAwsOfferingResponse(
  final DefenderCspmAwsOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderCspmAws',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderCspmDockerHubOfferingResponse(
  final DefenderCspmDockerHubOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderCspmDockerHub',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderCspmGcpOfferingResponse(
  final DefenderCspmGcpOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderCspmGcp',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderCspmJFrogOfferingResponse(
  final DefenderCspmJFrogOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderCspmJFrog',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersAwsOfferingResponse(
  final DefenderForContainersAwsOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForContainersAws',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersDockerHubOfferingResponse(
  final DefenderForContainersDockerHubOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForContainersDockerHub',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersGcpOfferingResponse(
  final DefenderForContainersGcpOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForContainersGcp',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderForContainersJFrogOfferingResponse(
  final DefenderForContainersJFrogOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForContainersJFrog',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderFoDatabasesAwsOfferingResponse(
  final DefenderFoDatabasesAwsOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForDatabasesAws',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderForDatabasesGcpOfferingResponse(
  final DefenderForDatabasesGcpOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForDatabasesGcp',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderForServersAwsOfferingResponse(
  final DefenderForServersAwsOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForServersAws',
    ...value.toMap(),
  };
}

final class const GetSecurityConnectorResultOfferingsUnionAsDefenderForServersGcpOfferingResponse(
  final DefenderForServersGcpOfferingResponse value,
) extends GetSecurityConnectorResultOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForServersGcp',
    ...value.toMap(),
  };
}
