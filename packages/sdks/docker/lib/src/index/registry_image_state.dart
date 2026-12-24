// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_image_auth_config.dart';
import 'registry_image_build.dart';

/// Input properties used for looking up and filtering RegistryImage resources.
class const RegistryImageState({
  /// Authentication configuration for the Docker registry. It is only used for this resource.
  final pulumi.Input<RegistryImageAuthConfig?>? authConfig,

  /// Configuration to build an image. Requires the `Use containerd for pulling and storing images` option to be disabled in the Docker Host(https://github.com/kreuzwerker/terraform-provider-docker/issues/534). Please see [docker build command reference](https://docs.docker.com/engine/reference/commandline/build/#options) too.
  final pulumi.Input<RegistryImageBuild?>? build,

  /// If `true`, the verification of TLS certificates of the server/registry is disabled. Defaults to `false`
  final pulumi.Input<bool?>? insecureSkipVerify,

  /// If true, then the Docker image won't be deleted on destroy operation. If this is false, it will delete the image from the docker registry on destroy operation. Defaults to `false`
  final pulumi.Input<bool?>? keepRemotely,

  /// The name of the Docker image.
  final pulumi.Input<String?>? name,

  /// The sha256 digest of the image.
  final pulumi.Input<String?>? sha256Digest,

  /// A map of arbitrary strings that, when changed, will force the `docker.RegistryImage` resource to be replaced. This can be used to repush a local image
  final pulumi.Input<Map<String, String>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryImageAuthConfig,
            Map<String, dynamic>
          >(authConfig, (value) => value.toMap()),
      'build':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryImageBuild,
            Map<String, dynamic>
          >(build, (value) => value.toMap()),
      'insecureSkipVerify': ?insecureSkipVerify,
      'keepRemotely': ?keepRemotely,
      'name': ?name,
      'sha256Digest': ?sha256Digest,
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfig: pulumi.decodeOptionalObjectInput(
        map['authConfig'],
        RegistryImageAuthConfig.fromMap,
      ),
      build: pulumi.decodeOptionalObjectInput(
        map['build'],
        RegistryImageBuild.fromMap,
      ),
      insecureSkipVerify: pulumi.decodeOptionalInput(
        map['insecureSkipVerify'],
        pulumi.decodeBool,
      ),
      keepRemotely: pulumi.decodeOptionalInput(
        map['keepRemotely'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sha256Digest: pulumi.decodeOptionalInput(
        map['sha256Digest'],
        pulumi.decodeString,
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
