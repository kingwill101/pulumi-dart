// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../index/provider_registry_auth.dart';

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  /// PEM-encoded content of Docker host CA certificate
  final pulumi.Input<String?>? caMaterial,

  /// PEM-encoded content of Docker client certificate
  final pulumi.Input<String?>? certMaterial,

  /// Path to directory with Docker TLS config
  final pulumi.Input<String?>? certPath,

  /// The name of the Docker context to use. Can also be set via `DOCKER_CONTEXT` environment variable. Overrides the `host` if set.
  final pulumi.Input<String?>? context,

  /// If set to `true`, the provider will not check if the Docker daemon is running. This is useful for resources/data_sourcess that do not require a running Docker daemon, such as the data source `docker.RegistryImage`.
  final pulumi.Input<bool?>? disableDockerDaemonCheck,

  /// The Docker daemon address
  final pulumi.Input<String?>? host,

  /// PEM-encoded content of Docker client private key
  final pulumi.Input<String?>? keyMaterial,
  final pulumi.Input<List<ProviderRegistryAuth>?>? registryAuth,

  /// Additional SSH option flags to be appended when using `ssh://` protocol
  final pulumi.Input<List<String>?>? sshOpts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caMaterial': ?caMaterial,
      'certMaterial': ?certMaterial,
      'certPath': ?certPath,
      'context': ?context,
      'disableDockerDaemonCheck': ?disableDockerDaemonCheck,
      'host': ?host,
      'keyMaterial': ?keyMaterial,
      'registryAuth':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProviderRegistryAuth>,
            List<Map<String, dynamic>>
          >(
            registryAuth,
            (value) =>
                pulumi.Input.encodeList<
                  ProviderRegistryAuth,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sshOpts': ?sshOpts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caMaterial: pulumi.decodeOptionalInput(
        map['caMaterial'],
        pulumi.decodeString,
      ),
      certMaterial: pulumi.decodeOptionalInput(
        map['certMaterial'],
        pulumi.decodeString,
      ),
      certPath: pulumi.decodeOptionalInput(
        map['certPath'],
        pulumi.decodeString,
      ),
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      disableDockerDaemonCheck: pulumi.decodeOptionalInput(
        map['disableDockerDaemonCheck'],
        pulumi.decodeBool,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      keyMaterial: pulumi.decodeOptionalInput(
        map['keyMaterial'],
        pulumi.decodeString,
      ),
      registryAuth: pulumi.decodeOptionalInput(
        map['registryAuth'],
        (value) => pulumi.decodeObjectList(value, ProviderRegistryAuth.fromMap),
      ),
      sshOpts: pulumi.decodeOptionalInput(
        map['sshOpts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
