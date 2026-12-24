// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEngineVersions.
class const GetEngineVersionsResult({
  /// Version of Kubernetes the service deploys by default.
  final String? defaultClusterVersion,

  /// The default image type provided by this version of the API.
  final String? defaultImageType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The latest version available in the given zone for use with master instances.
  final String? latestMasterVersion,

  /// The latest version available in the given zone for use with node instances.
  final String? latestNodeVersion,
  final String? location,
  final String? project,

  /// A map from a release channel name to the channel's default version. See the docs on [available release channel names](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters#Cluster.Channel_1) for more details.
  final Map<String, String>? releaseChannelDefaultVersion,

  /// A map from a release channel name to the channel's latest version. See the docs on [available release channel names](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters#Cluster.Channel_1) for more details.
  final Map<String, String>? releaseChannelLatestVersion,

  /// A map from a release channel name to the channel's auto upgrade target version. See the docs on [available release channel names](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters#Cluster.Channel_1) for more details.
  final Map<String, String>? releaseChannelUpgradeTargetVersion,

  /// A list of the valid image types available in the given zone.
  final List<String>? validImageTypes,

  /// A list of versions available in the given zone for use with master instances.
  final List<String>? validMasterVersions,

  /// A list of versions available in the given zone for use with node instances.
  final List<String>? validNodeVersions,
  final String? versionPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultClusterVersion': ?defaultClusterVersion,
      'defaultImageType': ?defaultImageType,
      'id': ?id,
      'latestMasterVersion': ?latestMasterVersion,
      'latestNodeVersion': ?latestNodeVersion,
      'location': ?location,
      'project': ?project,
      'releaseChannelDefaultVersion': ?releaseChannelDefaultVersion,
      'releaseChannelLatestVersion': ?releaseChannelLatestVersion,
      'releaseChannelUpgradeTargetVersion': ?releaseChannelUpgradeTargetVersion,
      'validImageTypes': ?validImageTypes,
      'validMasterVersions': ?validMasterVersions,
      'validNodeVersions': ?validNodeVersions,
      'versionPrefix': ?versionPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultClusterVersion: pulumi.decodeOptional(
        map['defaultClusterVersion'],
        pulumi.decodeString,
      ),
      defaultImageType: pulumi.decodeOptional(
        map['defaultImageType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latestMasterVersion: pulumi.decodeOptional(
        map['latestMasterVersion'],
        pulumi.decodeString,
      ),
      latestNodeVersion: pulumi.decodeOptional(
        map['latestNodeVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      releaseChannelDefaultVersion: pulumi.decodeOptional(
        map['releaseChannelDefaultVersion'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      releaseChannelLatestVersion: pulumi.decodeOptional(
        map['releaseChannelLatestVersion'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      releaseChannelUpgradeTargetVersion: pulumi.decodeOptional(
        map['releaseChannelUpgradeTargetVersion'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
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
      versionPrefix: pulumi.decodeOptional(
        map['versionPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
