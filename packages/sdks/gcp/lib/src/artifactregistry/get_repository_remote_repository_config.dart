// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_remote_repository_config_apt_repository.dart';
import 'get_repository_remote_repository_config_common_repository.dart';
import 'get_repository_remote_repository_config_docker_repository.dart';
import 'get_repository_remote_repository_config_maven_repository.dart';
import 'get_repository_remote_repository_config_npm_repository.dart';
import 'get_repository_remote_repository_config_python_repository.dart';
import 'get_repository_remote_repository_config_upstream_credential.dart';
import 'get_repository_remote_repository_config_yum_repository.dart';

class const GetRepositoryRemoteRepositoryConfig({
  /// Specific settings for an Apt remote repository.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigAptRepository>
  >
  aptRepositories,

  /// Specific settings for an Artifact Registory remote repository.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigCommonRepository>
  >
  commonRepositories,

  /// The description of the remote source.
  required final pulumi.Input<String> description,

  /// If true, the remote repository upstream and upstream credentials will
  /// not be validated.
  required final pulumi.Input<bool> disableUpstreamValidation,

  /// Specific settings for a Docker remote repository.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigDockerRepository>
  >
  dockerRepositories,

  /// Specific settings for a Maven remote repository.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigMavenRepository>
  >
  mavenRepositories,

  /// The repository will act as a non-caching proxy (connector mode).
  required final pulumi.Input<List<Map<String, dynamic>>> noCaches,

  /// Specific settings for an Npm remote repository.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigNpmRepository>
  >
  npmRepositories,

  /// Specific settings for a Python remote repository.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigPythonRepository>
  >
  pythonRepositories,

  /// The credentials used to access the remote repository.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigUpstreamCredential>
  >
  upstreamCredentials,

  /// Specific settings for an Yum remote repository.
  required final pulumi.Input<
    List<GetRepositoryRemoteRepositoryConfigYumRepository>
  >
  yumRepositories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aptRepositories':
          pulumi.Input.mapInputValue<
            List<GetRepositoryRemoteRepositoryConfigAptRepository>,
            List<Map<String, dynamic>>
          >(
            aptRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigAptRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'commonRepositories':
          pulumi.Input.mapInputValue<
            List<GetRepositoryRemoteRepositoryConfigCommonRepository>,
            List<Map<String, dynamic>>
          >(
            commonRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigCommonRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': description,
      'disableUpstreamValidation': disableUpstreamValidation,
      'dockerRepositories':
          pulumi.Input.mapInputValue<
            List<GetRepositoryRemoteRepositoryConfigDockerRepository>,
            List<Map<String, dynamic>>
          >(
            dockerRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigDockerRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mavenRepositories':
          pulumi.Input.mapInputValue<
            List<GetRepositoryRemoteRepositoryConfigMavenRepository>,
            List<Map<String, dynamic>>
          >(
            mavenRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigMavenRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noCaches': noCaches,
      'npmRepositories':
          pulumi.Input.mapInputValue<
            List<GetRepositoryRemoteRepositoryConfigNpmRepository>,
            List<Map<String, dynamic>>
          >(
            npmRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigNpmRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pythonRepositories':
          pulumi.Input.mapInputValue<
            List<GetRepositoryRemoteRepositoryConfigPythonRepository>,
            List<Map<String, dynamic>>
          >(
            pythonRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigPythonRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'upstreamCredentials':
          pulumi.Input.mapInputValue<
            List<GetRepositoryRemoteRepositoryConfigUpstreamCredential>,
            List<Map<String, dynamic>>
          >(
            upstreamCredentials,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigUpstreamCredential,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'yumRepositories':
          pulumi.Input.mapInputValue<
            List<GetRepositoryRemoteRepositoryConfigYumRepository>,
            List<Map<String, dynamic>>
          >(
            yumRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryRemoteRepositoryConfigYumRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aptRepositories: pulumi.decodeInput(
        map['aptRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigAptRepository.fromMap,
        ),
      ),
      commonRepositories: pulumi.decodeInput(
        map['commonRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigCommonRepository.fromMap,
        ),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disableUpstreamValidation: pulumi.decodeInput(
        map['disableUpstreamValidation'],
        pulumi.decodeBool,
      ),
      dockerRepositories: pulumi.decodeInput(
        map['dockerRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigDockerRepository.fromMap,
        ),
      ),
      mavenRepositories: pulumi.decodeInput(
        map['mavenRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigMavenRepository.fromMap,
        ),
      ),
      noCaches: pulumi.decodeInput(
        map['noCaches'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      npmRepositories: pulumi.decodeInput(
        map['npmRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigNpmRepository.fromMap,
        ),
      ),
      pythonRepositories: pulumi.decodeInput(
        map['pythonRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigPythonRepository.fromMap,
        ),
      ),
      upstreamCredentials: pulumi.decodeInput(
        map['upstreamCredentials'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigUpstreamCredential.fromMap,
        ),
      ),
      yumRepositories: pulumi.decodeInput(
        map['yumRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfigYumRepository.fromMap,
        ),
      ),
    );
  }
}
