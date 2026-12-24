// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_config_response.dart';

/// Runtime configuration for a workload.
class const RuntimeConfigResponse({
  /// Optional. Optional custom container image for the job runtime environment. If not specified, a default container image will be used.
  required final pulumi.Input<String> containerImage,

  /// Optional. A mapping of property names to values, which are used to configure workload execution.
  required final pulumi.Input<Map<String, String>> properties,

  /// Optional. Dependency repository configuration.
  required final pulumi.Input<RepositoryConfigResponse> repositoryConfig,

  /// Optional. Version of the batch runtime.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerImage': containerImage,
      'properties': properties,
      'repositoryConfig':
          pulumi.Input.mapInputValue<
            RepositoryConfigResponse,
            Map<String, dynamic>
          >(repositoryConfig, (value) => value.toMap()),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerImage: pulumi.decodeInput(
        map['containerImage'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      repositoryConfig: pulumi.decodeObjectInput(
        map['repositoryConfig'],
        RepositoryConfigResponse.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
