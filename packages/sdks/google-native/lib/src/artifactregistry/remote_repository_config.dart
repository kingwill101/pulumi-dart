// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apt_repository.dart';
import 'docker_repository.dart';
import 'maven_repository.dart';
import 'npm_repository.dart';
import 'python_repository.dart';
import 'upstream_credentials.dart';
import 'yum_repository.dart';

/// Remote repository configuration.
class const RemoteRepositoryConfig({
  /// Specific settings for an Apt remote repository.
  final pulumi.Input<AptRepository?>? aptRepository,

  /// The description of the remote source.
  final pulumi.Input<String?>? description,

  /// Specific settings for a Docker remote repository.
  final pulumi.Input<DockerRepository?>? dockerRepository,

  /// Specific settings for a Maven remote repository.
  final pulumi.Input<MavenRepository?>? mavenRepository,

  /// Specific settings for an Npm remote repository.
  final pulumi.Input<NpmRepository?>? npmRepository,

  /// Specific settings for a Python remote repository.
  final pulumi.Input<PythonRepository?>? pythonRepository,

  /// Optional. The credentials used to access the remote repository.
  final pulumi.Input<UpstreamCredentials?>? upstreamCredentials,

  /// Specific settings for a Yum remote repository.
  final pulumi.Input<YumRepository?>? yumRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aptRepository':
          ?pulumi.Input.mapOptionalInputValue<
            AptRepository,
            Map<String, dynamic>
          >(aptRepository, (value) => value.toMap()),
      'description': ?description,
      'dockerRepository':
          ?pulumi.Input.mapOptionalInputValue<
            DockerRepository,
            Map<String, dynamic>
          >(dockerRepository, (value) => value.toMap()),
      'mavenRepository':
          ?pulumi.Input.mapOptionalInputValue<
            MavenRepository,
            Map<String, dynamic>
          >(mavenRepository, (value) => value.toMap()),
      'npmRepository':
          ?pulumi.Input.mapOptionalInputValue<
            NpmRepository,
            Map<String, dynamic>
          >(npmRepository, (value) => value.toMap()),
      'pythonRepository':
          ?pulumi.Input.mapOptionalInputValue<
            PythonRepository,
            Map<String, dynamic>
          >(pythonRepository, (value) => value.toMap()),
      'upstreamCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            UpstreamCredentials,
            Map<String, dynamic>
          >(upstreamCredentials, (value) => value.toMap()),
      'yumRepository':
          ?pulumi.Input.mapOptionalInputValue<
            YumRepository,
            Map<String, dynamic>
          >(yumRepository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aptRepository: pulumi.decodeOptionalObjectInput(
        map['aptRepository'],
        AptRepository.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dockerRepository: pulumi.decodeOptionalObjectInput(
        map['dockerRepository'],
        DockerRepository.fromMap,
      ),
      mavenRepository: pulumi.decodeOptionalObjectInput(
        map['mavenRepository'],
        MavenRepository.fromMap,
      ),
      npmRepository: pulumi.decodeOptionalObjectInput(
        map['npmRepository'],
        NpmRepository.fromMap,
      ),
      pythonRepository: pulumi.decodeOptionalObjectInput(
        map['pythonRepository'],
        PythonRepository.fromMap,
      ),
      upstreamCredentials: pulumi.decodeOptionalObjectInput(
        map['upstreamCredentials'],
        UpstreamCredentials.fromMap,
      ),
      yumRepository: pulumi.decodeOptionalObjectInput(
        map['yumRepository'],
        YumRepository.fromMap,
      ),
    );
  }
}
