import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_environment_data.dart';
import 'azure_dev_ops_scope_environment_data.dart';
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
