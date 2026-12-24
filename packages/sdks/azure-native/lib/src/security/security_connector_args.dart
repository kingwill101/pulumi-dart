import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_environment_data.dart';
import 'azure_dev_ops_scope_environment_data.dart';
import 'cspm_monitor_aws_offering.dart';
import 'cspm_monitor_azure_dev_ops_offering.dart';
import 'cspm_monitor_docker_hub_offering.dart';
import 'cspm_monitor_gcp_offering.dart';
import 'cspm_monitor_git_lab_offering.dart';
import 'cspm_monitor_github_offering.dart';
import 'cspm_monitor_jfrog_offering.dart';
import 'defender_cspm_aws_offering.dart';
import 'defender_cspm_docker_hub_offering.dart';
import 'defender_cspm_gcp_offering.dart';
import 'defender_cspm_jfrog_offering.dart';
import 'defender_fo_databases_aws_offering.dart';
import 'defender_for_containers_aws_offering.dart';
import 'defender_for_containers_docker_hub_offering.dart';
import 'defender_for_containers_gcp_offering.dart';
import 'defender_for_containers_jfrog_offering.dart';
import 'defender_for_databases_gcp_offering.dart';
import 'defender_for_servers_aws_offering.dart';
import 'defender_for_servers_gcp_offering.dart';
import 'docker_hub_environment_data.dart';
import 'gcp_project_environment_data.dart';
import 'github_scope_environment_data.dart';
import 'gitlab_scope_environment_data.dart';
import 'jfrog_environment_data.dart';

/// {@template pulumi_security_security_connector_args_doc}
/// The set of arguments for SecurityConnector.
/// {@endtemplate}
/// {@macro pulumi_security_security_connector_args_doc}
class const SecurityConnectorArgs({
  /// The security connector environment data.
  final pulumi.Input<dynamic>? environmentData,

  /// The multi cloud resource's cloud name.
  final pulumi.Input<dynamic>? environmentName,

  /// The multi cloud resource identifier (account id in case of AWS connector, project number in case of GCP connector).
  final pulumi.Input<String?>? hierarchyIdentifier,

  /// Kind of the resource
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// A collection of offerings for the security connector.
  final pulumi.Input<List<dynamic>?>? offerings,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The security connector name.
  final pulumi.Input<String?>? securityConnectorName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [environmentData].
  pulumi.Output<SecurityConnectorArgsEnvironmentDataUnion?>?
  get environmentDataValue => switch (environmentData) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SecurityConnectorArgsEnvironmentDataUnion?>(
        input,
        (value) => value == null
            ? null
            : SecurityConnectorArgsEnvironmentDataUnion.fromValue(value),
      ),
  };

  /// Typed view of [offerings].
  pulumi.Output<List<SecurityConnectorArgsOfferingsUnion>?>?
  get offeringsValue =>
      offerings?.toOutput().apply<List<SecurityConnectorArgsOfferingsUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<SecurityConnectorArgsOfferingsUnion>>(
              value,
              (items) => pulumi.decodeList<SecurityConnectorArgsOfferingsUnion>(
                items,
                SecurityConnectorArgsOfferingsUnion.fromValue,
              ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentData': ?environmentData,
      'environmentName': ?environmentName,
      'hierarchyIdentifier': ?hierarchyIdentifier,
      'kind': ?kind,
      'location': ?location,
      'offerings': ?offerings,
      'resourceGroupName': resourceGroupName,
      'securityConnectorName': ?securityConnectorName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentData: pulumi.decodeOptionalInput(
        map['environmentData'],
        (value) => value,
      ),
      environmentName: pulumi.decodeOptionalInput(
        map['environmentName'],
        (value) => value,
      ),
      hierarchyIdentifier: pulumi.decodeOptionalInput(
        map['hierarchyIdentifier'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      offerings: pulumi.decodeOptionalInput(
        map['offerings'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityConnectorName: pulumi.decodeOptionalInput(
        map['securityConnectorName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'environmentType' wire property.
sealed class SecurityConnectorArgsEnvironmentDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SecurityConnectorArgsEnvironmentDataUnion item => item,
    AwsEnvironmentData item =>
      SecurityConnectorArgsEnvironmentDataUnionAsAwsEnvironmentData(item),
    AzureDevOpsScopeEnvironmentData item =>
      SecurityConnectorArgsEnvironmentDataUnionAsAzureDevOpsScopeEnvironmentData(
        item,
      ),
    DockerHubEnvironmentData item =>
      SecurityConnectorArgsEnvironmentDataUnionAsDockerHubEnvironmentData(item),
    GcpProjectEnvironmentData item =>
      SecurityConnectorArgsEnvironmentDataUnionAsGcpProjectEnvironmentData(
        item,
      ),
    GithubScopeEnvironmentData item =>
      SecurityConnectorArgsEnvironmentDataUnionAsGithubScopeEnvironmentData(
        item,
      ),
    GitlabScopeEnvironmentData item =>
      SecurityConnectorArgsEnvironmentDataUnionAsGitlabScopeEnvironmentData(
        item,
      ),
    JFrogEnvironmentData item =>
      SecurityConnectorArgsEnvironmentDataUnionAsJFrogEnvironmentData(item),
    Map map => pulumi.decodeObject(
      map,
      SecurityConnectorArgsEnvironmentDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SecurityConnectorArgsEnvironmentDataUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['environmentType']) {
    'AwsAccount' =>
      SecurityConnectorArgsEnvironmentDataUnionAsAwsEnvironmentData(
        AwsEnvironmentData.fromMap(map),
      ),
    'AzureDevOpsScope' =>
      SecurityConnectorArgsEnvironmentDataUnionAsAzureDevOpsScopeEnvironmentData(
        AzureDevOpsScopeEnvironmentData.fromMap(map),
      ),
    'DockerHubOrganization' =>
      SecurityConnectorArgsEnvironmentDataUnionAsDockerHubEnvironmentData(
        DockerHubEnvironmentData.fromMap(map),
      ),
    'GcpProject' =>
      SecurityConnectorArgsEnvironmentDataUnionAsGcpProjectEnvironmentData(
        GcpProjectEnvironmentData.fromMap(map),
      ),
    'GithubScope' =>
      SecurityConnectorArgsEnvironmentDataUnionAsGithubScopeEnvironmentData(
        GithubScopeEnvironmentData.fromMap(map),
      ),
    'GitlabScope' =>
      SecurityConnectorArgsEnvironmentDataUnionAsGitlabScopeEnvironmentData(
        GitlabScopeEnvironmentData.fromMap(map),
      ),
    'JFrogArtifactory' =>
      SecurityConnectorArgsEnvironmentDataUnionAsJFrogEnvironmentData(
        JFrogEnvironmentData.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SecurityConnectorArgsEnvironmentDataUnion discriminator',
    ),
  };
}

final class const SecurityConnectorArgsEnvironmentDataUnionAsAwsEnvironmentData(
  final AwsEnvironmentData value,
) extends SecurityConnectorArgsEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'AwsAccount',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsEnvironmentDataUnionAsAzureDevOpsScopeEnvironmentData(
  final AzureDevOpsScopeEnvironmentData value,
) extends SecurityConnectorArgsEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'AzureDevOpsScope',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsEnvironmentDataUnionAsDockerHubEnvironmentData(
  final DockerHubEnvironmentData value,
) extends SecurityConnectorArgsEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'DockerHubOrganization',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsEnvironmentDataUnionAsGcpProjectEnvironmentData(
  final GcpProjectEnvironmentData value,
) extends SecurityConnectorArgsEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'GcpProject',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsEnvironmentDataUnionAsGithubScopeEnvironmentData(
  final GithubScopeEnvironmentData value,
) extends SecurityConnectorArgsEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'GithubScope',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsEnvironmentDataUnionAsGitlabScopeEnvironmentData(
  final GitlabScopeEnvironmentData value,
) extends SecurityConnectorArgsEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'GitlabScope',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsEnvironmentDataUnionAsJFrogEnvironmentData(
  final JFrogEnvironmentData value,
) extends SecurityConnectorArgsEnvironmentDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'environmentType': 'JFrogArtifactory',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'offeringType' wire property.
sealed class SecurityConnectorArgsOfferingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SecurityConnectorArgsOfferingsUnion item => item,
    CspmMonitorAwsOffering item =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorAwsOffering(item),
    CspmMonitorAzureDevOpsOffering item =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorAzureDevOpsOffering(item),
    CspmMonitorDockerHubOffering item =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorDockerHubOffering(item),
    CspmMonitorGcpOffering item =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorGcpOffering(item),
    CspmMonitorGitLabOffering item =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorGitLabOffering(item),
    CspmMonitorGithubOffering item =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorGithubOffering(item),
    CspmMonitorJFrogOffering item =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorJFrogOffering(item),
    DefenderCspmAwsOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderCspmAwsOffering(item),
    DefenderCspmDockerHubOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderCspmDockerHubOffering(item),
    DefenderCspmGcpOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderCspmGcpOffering(item),
    DefenderCspmJFrogOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderCspmJFrogOffering(item),
    DefenderForContainersAwsOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForContainersAwsOffering(
        item,
      ),
    DefenderForContainersDockerHubOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForContainersDockerHubOffering(
        item,
      ),
    DefenderForContainersGcpOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForContainersGcpOffering(
        item,
      ),
    DefenderForContainersJFrogOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForContainersJFrogOffering(
        item,
      ),
    DefenderFoDatabasesAwsOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderFoDatabasesAwsOffering(item),
    DefenderForDatabasesGcpOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForDatabasesGcpOffering(
        item,
      ),
    DefenderForServersAwsOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForServersAwsOffering(item),
    DefenderForServersGcpOffering item =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForServersGcpOffering(item),
    Map map => pulumi.decodeObject(
      map,
      SecurityConnectorArgsOfferingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SecurityConnectorArgsOfferingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['offeringType']) {
    'CspmMonitorAws' =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorAwsOffering(
        CspmMonitorAwsOffering.fromMap(map),
      ),
    'CspmMonitorAzureDevOps' =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorAzureDevOpsOffering(
        CspmMonitorAzureDevOpsOffering.fromMap(map),
      ),
    'CspmMonitorDockerHub' =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorDockerHubOffering(
        CspmMonitorDockerHubOffering.fromMap(map),
      ),
    'CspmMonitorGcp' =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorGcpOffering(
        CspmMonitorGcpOffering.fromMap(map),
      ),
    'CspmMonitorGitLab' =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorGitLabOffering(
        CspmMonitorGitLabOffering.fromMap(map),
      ),
    'CspmMonitorGithub' =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorGithubOffering(
        CspmMonitorGithubOffering.fromMap(map),
      ),
    'CspmMonitorJFrog' =>
      SecurityConnectorArgsOfferingsUnionAsCspmMonitorJFrogOffering(
        CspmMonitorJFrogOffering.fromMap(map),
      ),
    'DefenderCspmAws' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderCspmAwsOffering(
        DefenderCspmAwsOffering.fromMap(map),
      ),
    'DefenderCspmDockerHub' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderCspmDockerHubOffering(
        DefenderCspmDockerHubOffering.fromMap(map),
      ),
    'DefenderCspmGcp' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderCspmGcpOffering(
        DefenderCspmGcpOffering.fromMap(map),
      ),
    'DefenderCspmJFrog' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderCspmJFrogOffering(
        DefenderCspmJFrogOffering.fromMap(map),
      ),
    'DefenderForContainersAws' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForContainersAwsOffering(
        DefenderForContainersAwsOffering.fromMap(map),
      ),
    'DefenderForContainersDockerHub' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForContainersDockerHubOffering(
        DefenderForContainersDockerHubOffering.fromMap(map),
      ),
    'DefenderForContainersGcp' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForContainersGcpOffering(
        DefenderForContainersGcpOffering.fromMap(map),
      ),
    'DefenderForContainersJFrog' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForContainersJFrogOffering(
        DefenderForContainersJFrogOffering.fromMap(map),
      ),
    'DefenderForDatabasesAws' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderFoDatabasesAwsOffering(
        DefenderFoDatabasesAwsOffering.fromMap(map),
      ),
    'DefenderForDatabasesGcp' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForDatabasesGcpOffering(
        DefenderForDatabasesGcpOffering.fromMap(map),
      ),
    'DefenderForServersAws' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForServersAwsOffering(
        DefenderForServersAwsOffering.fromMap(map),
      ),
    'DefenderForServersGcp' =>
      SecurityConnectorArgsOfferingsUnionAsDefenderForServersGcpOffering(
        DefenderForServersGcpOffering.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SecurityConnectorArgsOfferingsUnion discriminator',
    ),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsCspmMonitorAwsOffering(
  final CspmMonitorAwsOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorAws',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsCspmMonitorAzureDevOpsOffering(
  final CspmMonitorAzureDevOpsOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorAzureDevOps',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsCspmMonitorDockerHubOffering(
  final CspmMonitorDockerHubOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorDockerHub',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsCspmMonitorGcpOffering(
  final CspmMonitorGcpOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorGcp',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsCspmMonitorGitLabOffering(
  final CspmMonitorGitLabOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorGitLab',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsCspmMonitorGithubOffering(
  final CspmMonitorGithubOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorGithub',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsCspmMonitorJFrogOffering(
  final CspmMonitorJFrogOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'CspmMonitorJFrog',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderCspmAwsOffering(
  final DefenderCspmAwsOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderCspmAws',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderCspmDockerHubOffering(
  final DefenderCspmDockerHubOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderCspmDockerHub',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderCspmGcpOffering(
  final DefenderCspmGcpOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderCspmGcp',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderCspmJFrogOffering(
  final DefenderCspmJFrogOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderCspmJFrog',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderForContainersAwsOffering(
  final DefenderForContainersAwsOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForContainersAws',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderForContainersDockerHubOffering(
  final DefenderForContainersDockerHubOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForContainersDockerHub',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderForContainersGcpOffering(
  final DefenderForContainersGcpOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForContainersGcp',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderForContainersJFrogOffering(
  final DefenderForContainersJFrogOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForContainersJFrog',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderFoDatabasesAwsOffering(
  final DefenderFoDatabasesAwsOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForDatabasesAws',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderForDatabasesGcpOffering(
  final DefenderForDatabasesGcpOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForDatabasesGcp',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderForServersAwsOffering(
  final DefenderForServersAwsOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForServersAws',
    ...value.toMap(),
  };
}

final class const SecurityConnectorArgsOfferingsUnionAsDefenderForServersGcpOffering(
  final DefenderForServersGcpOffering value,
) extends SecurityConnectorArgsOfferingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'offeringType': 'DefenderForServersGcp',
    ...value.toMap(),
  };
}
