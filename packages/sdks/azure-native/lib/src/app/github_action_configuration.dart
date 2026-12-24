// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_credentials.dart';
import 'environment_variable.dart';
import 'registry_info.dart';

/// Configuration properties that define the mutable settings of a Container App SourceControl
class const GithubActionConfiguration({
  /// AzureCredentials configurations.
  final pulumi.Input<AzureCredentials?>? azureCredentials,

  /// List of environment variables to be passed to the build.
  final pulumi.Input<List<EnvironmentVariable>?>? buildEnvironmentVariables,

  /// Context path
  final pulumi.Input<String?>? contextPath,

  /// Dockerfile path
  final pulumi.Input<String?>? dockerfilePath,

  /// One time Github PAT to configure github environment
  final pulumi.Input<String?>? githubPersonalAccessToken,

  /// Image name
  final pulumi.Input<String?>? image,

  /// Operation system
  final pulumi.Input<String?>? os,

  /// Code or Image
  final pulumi.Input<String?>? publishType,

  /// Registry configurations.
  final pulumi.Input<RegistryInfo?>? registryInfo,

  /// Runtime stack
  final pulumi.Input<String?>? runtimeStack,

  /// Runtime version
  final pulumi.Input<String?>? runtimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            AzureCredentials,
            Map<String, dynamic>
          >(azureCredentials, (value) => value.toMap()),
      'buildEnvironmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVariable>,
            List<Map<String, dynamic>>
          >(
            buildEnvironmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'contextPath': ?contextPath,
      'dockerfilePath': ?dockerfilePath,
      'githubPersonalAccessToken': ?githubPersonalAccessToken,
      'image': ?image,
      'os': ?os,
      'publishType': ?publishType,
      'registryInfo':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryInfo,
            Map<String, dynamic>
          >(registryInfo, (value) => value.toMap()),
      'runtimeStack': ?runtimeStack,
      'runtimeVersion': ?runtimeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureCredentials: pulumi.decodeOptionalObjectInput(
        map['azureCredentials'],
        AzureCredentials.fromMap,
      ),
      buildEnvironmentVariables: pulumi.decodeOptionalInput(
        map['buildEnvironmentVariables'],
        (value) => pulumi.decodeObjectList(value, EnvironmentVariable.fromMap),
      ),
      contextPath: pulumi.decodeOptionalInput(
        map['contextPath'],
        pulumi.decodeString,
      ),
      dockerfilePath: pulumi.decodeOptionalInput(
        map['dockerfilePath'],
        pulumi.decodeString,
      ),
      githubPersonalAccessToken: pulumi.decodeOptionalInput(
        map['githubPersonalAccessToken'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      os: pulumi.decodeOptionalInput(map['os'], pulumi.decodeString),
      publishType: pulumi.decodeOptionalInput(
        map['publishType'],
        pulumi.decodeString,
      ),
      registryInfo: pulumi.decodeOptionalObjectInput(
        map['registryInfo'],
        RegistryInfo.fromMap,
      ),
      runtimeStack: pulumi.decodeOptionalInput(
        map['runtimeStack'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeOptionalInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
