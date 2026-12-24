// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_source_configuration_code_repository_code_configuration.dart';
import 'service_source_configuration_code_repository_source_code_version.dart';

class const ServiceSourceConfigurationCodeRepository({
  /// Configuration for building and running the service from a source code repository. See `codeConfiguration` below.
  final pulumi.Input<
    ServiceSourceConfigurationCodeRepositoryCodeConfiguration?
  >?
  codeConfiguration,

  /// Location of the repository that contains the source code.
  required final pulumi.Input<String> repositoryUrl,

  /// Version that should be used within the source code repository. See `sourceCodeVersion` below.
  required final pulumi.Input<
    ServiceSourceConfigurationCodeRepositorySourceCodeVersion
  >
  sourceCodeVersion,

  /// Path of the directory that stores source code and configuration files. The build and start commands also execute from here. The path is absolute from root and, if not specified, defaults to the repository root.
  final pulumi.Input<String?>? sourceDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSourceConfigurationCodeRepositoryCodeConfiguration,
            Map<String, dynamic>
          >(codeConfiguration, (value) => value.toMap()),
      'repositoryUrl': repositoryUrl,
      'sourceCodeVersion':
          pulumi.Input.mapInputValue<
            ServiceSourceConfigurationCodeRepositorySourceCodeVersion,
            Map<String, dynamic>
          >(sourceCodeVersion, (value) => value.toMap()),
      'sourceDirectory': ?sourceDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeConfiguration: pulumi.decodeOptionalObjectInput(
        map['codeConfiguration'],
        ServiceSourceConfigurationCodeRepositoryCodeConfiguration.fromMap,
      ),
      repositoryUrl: pulumi.decodeInput(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
      sourceCodeVersion: pulumi.decodeObjectInput(
        map['sourceCodeVersion'],
        ServiceSourceConfigurationCodeRepositorySourceCodeVersion.fromMap,
      ),
      sourceDirectory: pulumi.decodeOptionalInput(
        map['sourceDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
