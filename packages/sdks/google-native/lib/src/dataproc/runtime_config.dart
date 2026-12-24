// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_config.dart';

/// Runtime configuration for a workload.
class const RuntimeConfig({
  /// Optional. Optional custom container image for the job runtime environment. If not specified, a default container image will be used.
  final pulumi.Input<String?>? containerImage,

  /// Optional. A mapping of property names to values, which are used to configure workload execution.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Optional. Dependency repository configuration.
  final pulumi.Input<RepositoryConfig?>? repositoryConfig,

  /// Optional. Version of the batch runtime.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerImage': ?containerImage,
      'properties': ?properties,
      'repositoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryConfig,
            Map<String, dynamic>
          >(repositoryConfig, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerImage: pulumi.decodeOptionalInput(
        map['containerImage'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      repositoryConfig: pulumi.decodeOptionalObjectInput(
        map['repositoryConfig'],
        RepositoryConfig.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
