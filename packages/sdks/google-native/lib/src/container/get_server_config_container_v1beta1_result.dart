// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'release_channel_config_response_container_v1beta1.dart';

/// Result data returned by getServerConfig.
class const GetServerConfigContainerV1beta1Result({
  /// List of release channel configurations.
  final List<ReleaseChannelConfigResponseContainerV1beta1>? channels,

  /// Version of Kubernetes the service deploys by default.
  final String? defaultClusterVersion,

  /// Default image type.
  final String? defaultImageType,

  /// List of valid image types.
  final List<String>? validImageTypes,

  /// List of valid master versions, in descending order.
  final List<String>? validMasterVersions,

  /// List of valid node upgrade target versions, in descending order.
  final List<String>? validNodeVersions,

  /// Maps of Kubernetes version and supported Windows server versions.
  final Map<String, String>? windowsVersionMaps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channels': ?switch (channels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ReleaseChannelConfigResponseContainerV1beta1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'defaultClusterVersion': ?defaultClusterVersion,
      'defaultImageType': ?defaultImageType,
      'validImageTypes': ?validImageTypes,
      'validMasterVersions': ?validMasterVersions,
      'validNodeVersions': ?validNodeVersions,
      'windowsVersionMaps': ?windowsVersionMaps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channels: pulumi.decodeOptional(
        map['channels'],
        (value) => pulumi.decodeObjectList(
          value,
          ReleaseChannelConfigResponseContainerV1beta1.fromMap,
        ),
      ),
      defaultClusterVersion: pulumi.decodeOptional(
        map['defaultClusterVersion'],
        pulumi.decodeString,
      ),
      defaultImageType: pulumi.decodeOptional(
        map['defaultImageType'],
        pulumi.decodeString,
      ),
      validImageTypes: pulumi.decodeOptional(
        map['validImageTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validMasterVersions: pulumi.decodeOptional(
        map['validMasterVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      validNodeVersions: pulumi.decodeOptional(
        map['validNodeVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      windowsVersionMaps: pulumi.decodeOptional(
        map['windowsVersionMaps'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
