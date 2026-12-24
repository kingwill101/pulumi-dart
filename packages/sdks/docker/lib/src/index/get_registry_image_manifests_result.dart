// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_registry_image_manifests_auth_config.dart';
import 'get_registry_image_manifests_manifest.dart';

/// Result data returned by getRegistryImageManifests.
class const GetRegistryImageManifestsResult({
  /// Authentication configuration for the Docker registry. It is only used for this resource.
  final GetRegistryImageManifestsAuthConfig? authConfig,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// If `true`, the verification of TLS certificates of the server/registry is disabled. Defaults to `false`
  final bool? insecureSkipVerify,

  /// The metadata for each manifest in the image
  final List<GetRegistryImageManifestsManifest>? manifests,

  /// The name of the Docker image, including any tags. e.g. `alpine:latest`
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfig': ?authConfig?.toMap(),
      'id': ?id,
      'insecureSkipVerify': ?insecureSkipVerify,
      'manifests': ?switch (manifests) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegistryImageManifestsManifest,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfig: pulumi.decodeNullableObject(
        map['authConfig'],
        GetRegistryImageManifestsAuthConfig.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      insecureSkipVerify: pulumi.decodeOptional(
        map['insecureSkipVerify'],
        pulumi.decodeBool,
      ),
      manifests: pulumi.decodeOptional(
        map['manifests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegistryImageManifestsManifest.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
