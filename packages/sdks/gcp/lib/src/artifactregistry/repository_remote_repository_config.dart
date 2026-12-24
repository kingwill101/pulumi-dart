// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_remote_repository_config_apt_repository.dart';
import 'repository_remote_repository_config_common_repository.dart';
import 'repository_remote_repository_config_docker_repository.dart';
import 'repository_remote_repository_config_maven_repository.dart';
import 'repository_remote_repository_config_npm_repository.dart';
import 'repository_remote_repository_config_python_repository.dart';
import 'repository_remote_repository_config_upstream_credentials.dart';
import 'repository_remote_repository_config_yum_repository.dart';

class const RepositoryRemoteRepositoryConfig({
  /// Specific settings for an Apt remote repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryRemoteRepositoryConfigAptRepository?>?
  aptRepository,

  /// Specific settings for an Artifact Registory remote repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryRemoteRepositoryConfigCommonRepository?>?
  commonRepository,

  /// The description of the remote source.
  final pulumi.Input<String?>? description,

  /// If true, the remote repository upstream and upstream credentials will
  /// not be validated.
  final pulumi.Input<bool?>? disableUpstreamValidation,

  /// Specific settings for a Docker remote repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryRemoteRepositoryConfigDockerRepository?>?
  dockerRepository,

  /// Specific settings for a Maven remote repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryRemoteRepositoryConfigMavenRepository?>?
  mavenRepository,

  /// The repository will act as a non-caching proxy (connector mode).
  final pulumi.Input<Map<String, dynamic>?>? noCache,

  /// Specific settings for an Npm remote repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryRemoteRepositoryConfigNpmRepository?>?
  npmRepository,

  /// Specific settings for a Python remote repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryRemoteRepositoryConfigPythonRepository?>?
  pythonRepository,

  /// The credentials used to access the remote repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryRemoteRepositoryConfigUpstreamCredentials?>?
  upstreamCredentials,

  /// Specific settings for an Yum remote repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryRemoteRepositoryConfigYumRepository?>?
  yumRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aptRepository':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigAptRepository,
            Map<String, dynamic>
          >(aptRepository, (value) => value.toMap()),
      'commonRepository':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigCommonRepository,
            Map<String, dynamic>
          >(commonRepository, (value) => value.toMap()),
      'description': ?description,
      'disableUpstreamValidation': ?disableUpstreamValidation,
      'dockerRepository':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigDockerRepository,
            Map<String, dynamic>
          >(dockerRepository, (value) => value.toMap()),
      'mavenRepository':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigMavenRepository,
            Map<String, dynamic>
          >(mavenRepository, (value) => value.toMap()),
      'noCache': ?noCache,
      'npmRepository':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigNpmRepository,
            Map<String, dynamic>
          >(npmRepository, (value) => value.toMap()),
      'pythonRepository':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigPythonRepository,
            Map<String, dynamic>
          >(pythonRepository, (value) => value.toMap()),
      'upstreamCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigUpstreamCredentials,
            Map<String, dynamic>
          >(upstreamCredentials, (value) => value.toMap()),
      'yumRepository':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfigYumRepository,
            Map<String, dynamic>
          >(yumRepository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aptRepository: pulumi.decodeOptionalObjectInput(
        map['aptRepository'],
        RepositoryRemoteRepositoryConfigAptRepository.fromMap,
      ),
      commonRepository: pulumi.decodeOptionalObjectInput(
        map['commonRepository'],
        RepositoryRemoteRepositoryConfigCommonRepository.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableUpstreamValidation: pulumi.decodeOptionalInput(
        map['disableUpstreamValidation'],
        pulumi.decodeBool,
      ),
      dockerRepository: pulumi.decodeOptionalObjectInput(
        map['dockerRepository'],
        RepositoryRemoteRepositoryConfigDockerRepository.fromMap,
      ),
      mavenRepository: pulumi.decodeOptionalObjectInput(
        map['mavenRepository'],
        RepositoryRemoteRepositoryConfigMavenRepository.fromMap,
      ),
      noCache: pulumi.decodeOptionalInput(
        map['noCache'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      npmRepository: pulumi.decodeOptionalObjectInput(
        map['npmRepository'],
        RepositoryRemoteRepositoryConfigNpmRepository.fromMap,
      ),
      pythonRepository: pulumi.decodeOptionalObjectInput(
        map['pythonRepository'],
        RepositoryRemoteRepositoryConfigPythonRepository.fromMap,
      ),
      upstreamCredentials: pulumi.decodeOptionalObjectInput(
        map['upstreamCredentials'],
        RepositoryRemoteRepositoryConfigUpstreamCredentials.fromMap,
      ),
      yumRepository: pulumi.decodeOptionalObjectInput(
        map['yumRepository'],
        RepositoryRemoteRepositoryConfigYumRepository.fromMap,
      ),
    );
  }
}
