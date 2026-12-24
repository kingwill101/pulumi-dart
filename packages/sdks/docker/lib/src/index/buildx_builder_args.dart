// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'buildx_builder_docker_container.dart';
import 'buildx_builder_kubernetes.dart';
import 'buildx_builder_remote.dart';

/// {@template pulumi_index_buildx_builder_buildx_builder_args_doc}
/// The set of arguments for BuildxBuilder.
/// {@endtemplate}
/// {@macro pulumi_index_buildx_builder_buildx_builder_args_doc}
class const BuildxBuilderArgs({
  /// Append a node to builder instead of changing it
  final pulumi.Input<bool?>? append,

  /// Automatically boot the builder after creation. Defaults to `false`
  final pulumi.Input<bool?>? bootstrap,

  /// BuildKit daemon config file
  final pulumi.Input<String?>? buildkitConfig,

  /// BuildKit flags to set for the builder.
  final pulumi.Input<String?>? buildkitFlags,

  /// Configuration block for the Docker-Container driver.
  final pulumi.Input<BuildxBuilderDockerContainer?>? dockerContainer,

  /// The driver to use for the Buildx builder (e.g., docker-container, kubernetes).
  final pulumi.Input<String?>? driver,

  /// Additional options for the Buildx driver in the form of `key=value,...`. These options are driver-specific.
  final pulumi.Input<Map<String, String>?>? driverOptions,

  /// The endpoint or context to use for the Buildx builder, where context is the name of a context from docker context ls and endpoint is the address for Docker socket (eg. DOCKER_HOST value). By default, the current Docker configuration is used for determining the context/endpoint value.
  final pulumi.Input<String?>? endpoint,

  /// Configuration block for the Kubernetes driver.
  final pulumi.Input<BuildxBuilderKubernetes?>? kubernetes,

  /// The name of the Buildx builder. IF not specified, a random name will be generated.
  final pulumi.Input<String?>? name,

  /// Create/modify node with given name
  final pulumi.Input<String?>? node,

  /// Fixed platforms for current node
  final pulumi.Input<List<String>?>? platforms,

  /// Configuration block for the Remote driver.
  final pulumi.Input<BuildxBuilderRemote?>? remote,

  /// Set the current builder instance as the default for the current context.
  final pulumi.Input<bool?>? use,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'append': ?append,
      'bootstrap': ?bootstrap,
      'buildkitConfig': ?buildkitConfig,
      'buildkitFlags': ?buildkitFlags,
      'dockerContainer':
          ?pulumi.Input.mapOptionalInputValue<
            BuildxBuilderDockerContainer,
            Map<String, dynamic>
          >(dockerContainer, (value) => value.toMap()),
      'driver': ?driver,
      'driverOptions': ?driverOptions,
      'endpoint': ?endpoint,
      'kubernetes':
          ?pulumi.Input.mapOptionalInputValue<
            BuildxBuilderKubernetes,
            Map<String, dynamic>
          >(kubernetes, (value) => value.toMap()),
      'name': ?name,
      'node': ?node,
      'platforms': ?platforms,
      'remote':
          ?pulumi.Input.mapOptionalInputValue<
            BuildxBuilderRemote,
            Map<String, dynamic>
          >(remote, (value) => value.toMap()),
      'use': ?use,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      append: pulumi.decodeOptionalInput(map['append'], pulumi.decodeBool),
      bootstrap: pulumi.decodeOptionalInput(
        map['bootstrap'],
        pulumi.decodeBool,
      ),
      buildkitConfig: pulumi.decodeOptionalInput(
        map['buildkitConfig'],
        pulumi.decodeString,
      ),
      buildkitFlags: pulumi.decodeOptionalInput(
        map['buildkitFlags'],
        pulumi.decodeString,
      ),
      dockerContainer: pulumi.decodeOptionalObjectInput(
        map['dockerContainer'],
        BuildxBuilderDockerContainer.fromMap,
      ),
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
      driverOptions: pulumi.decodeOptionalInput(
        map['driverOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      kubernetes: pulumi.decodeOptionalObjectInput(
        map['kubernetes'],
        BuildxBuilderKubernetes.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      node: pulumi.decodeOptionalInput(map['node'], pulumi.decodeString),
      platforms: pulumi.decodeOptionalInput(
        map['platforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      remote: pulumi.decodeOptionalObjectInput(
        map['remote'],
        BuildxBuilderRemote.fromMap,
      ),
      use: pulumi.decodeOptionalInput(map['use'], pulumi.decodeBool),
    );
  }
}
