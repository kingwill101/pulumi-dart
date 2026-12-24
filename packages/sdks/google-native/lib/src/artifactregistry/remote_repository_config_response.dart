// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apt_repository_response.dart';
import 'docker_repository_response.dart';
import 'maven_repository_response.dart';
import 'npm_repository_response.dart';
import 'python_repository_response.dart';
import 'upstream_credentials_response.dart';
import 'yum_repository_response.dart';

/// Remote repository configuration.
class const RemoteRepositoryConfigResponse({
  /// Specific settings for an Apt remote repository.
  required final pulumi.Input<AptRepositoryResponse> aptRepository,

  /// The description of the remote source.
  required final pulumi.Input<String> description,

  /// Specific settings for a Docker remote repository.
  required final pulumi.Input<DockerRepositoryResponse> dockerRepository,

  /// Specific settings for a Maven remote repository.
  required final pulumi.Input<MavenRepositoryResponse> mavenRepository,

  /// Specific settings for an Npm remote repository.
  required final pulumi.Input<NpmRepositoryResponse> npmRepository,

  /// Specific settings for a Python remote repository.
  required final pulumi.Input<PythonRepositoryResponse> pythonRepository,

  /// Optional. The credentials used to access the remote repository.
  required final pulumi.Input<UpstreamCredentialsResponse> upstreamCredentials,

  /// Specific settings for a Yum remote repository.
  required final pulumi.Input<YumRepositoryResponse> yumRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aptRepository':
          pulumi.Input.mapInputValue<
            AptRepositoryResponse,
            Map<String, dynamic>
          >(aptRepository, (value) => value.toMap()),
      'description': description,
      'dockerRepository':
          pulumi.Input.mapInputValue<
            DockerRepositoryResponse,
            Map<String, dynamic>
          >(dockerRepository, (value) => value.toMap()),
      'mavenRepository':
          pulumi.Input.mapInputValue<
            MavenRepositoryResponse,
            Map<String, dynamic>
          >(mavenRepository, (value) => value.toMap()),
      'npmRepository':
          pulumi.Input.mapInputValue<
            NpmRepositoryResponse,
            Map<String, dynamic>
          >(npmRepository, (value) => value.toMap()),
      'pythonRepository':
          pulumi.Input.mapInputValue<
            PythonRepositoryResponse,
            Map<String, dynamic>
          >(pythonRepository, (value) => value.toMap()),
      'upstreamCredentials':
          pulumi.Input.mapInputValue<
            UpstreamCredentialsResponse,
            Map<String, dynamic>
          >(upstreamCredentials, (value) => value.toMap()),
      'yumRepository':
          pulumi.Input.mapInputValue<
            YumRepositoryResponse,
            Map<String, dynamic>
          >(yumRepository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aptRepository: pulumi.decodeObjectInput(
        map['aptRepository'],
        AptRepositoryResponse.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      dockerRepository: pulumi.decodeObjectInput(
        map['dockerRepository'],
        DockerRepositoryResponse.fromMap,
      ),
      mavenRepository: pulumi.decodeObjectInput(
        map['mavenRepository'],
        MavenRepositoryResponse.fromMap,
      ),
      npmRepository: pulumi.decodeObjectInput(
        map['npmRepository'],
        NpmRepositoryResponse.fromMap,
      ),
      pythonRepository: pulumi.decodeObjectInput(
        map['pythonRepository'],
        PythonRepositoryResponse.fromMap,
      ),
      upstreamCredentials: pulumi.decodeObjectInput(
        map['upstreamCredentials'],
        UpstreamCredentialsResponse.fromMap,
      ),
      yumRepository: pulumi.decodeObjectInput(
        map['yumRepository'],
        YumRepositoryResponse.fromMap,
      ),
    );
  }
}
