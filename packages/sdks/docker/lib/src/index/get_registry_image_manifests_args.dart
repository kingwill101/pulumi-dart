// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_registry_image_manifests_auth_config.dart';

/// {@template pulumi_index_get_registry_image_manifests_get_registry_image_manifests_args_doc}
/// Arguments for getRegistryImageManifests.
/// {@endtemplate}
/// {@macro pulumi_index_get_registry_image_manifests_get_registry_image_manifests_args_doc}
class const GetRegistryImageManifestsArgs({
  /// Authentication configuration for the Docker registry. It is only used for this resource.
  final pulumi.Input<GetRegistryImageManifestsAuthConfig?>? authConfig,

  /// If `true`, the verification of TLS certificates of the server/registry is disabled. Defaults to `false`
  final pulumi.Input<bool?>? insecureSkipVerify,

  /// The name of the Docker image, including any tags. e.g. `alpine:latest`
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GetRegistryImageManifestsAuthConfig,
            Map<String, dynamic>
          >(authConfig, (value) => value.toMap()),
      'insecureSkipVerify': ?insecureSkipVerify,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfig: pulumi.decodeOptionalObjectInput(
        map['authConfig'],
        GetRegistryImageManifestsAuthConfig.fromMap,
      ),
      insecureSkipVerify: pulumi.decodeOptionalInput(
        map['insecureSkipVerify'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
