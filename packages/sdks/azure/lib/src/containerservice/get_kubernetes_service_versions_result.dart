// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKubernetesServiceVersions.
class const GetKubernetesServiceVersionsResult({
  /// The N-1 minor non-preview version and latest patch.
  final String? defaultVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includePreview,

  /// The most recent version available. If `includePreview == false`, this is the most recent non-preview version available.
  final String? latestVersion,
  final String? location,
  final String? versionPrefix,

  /// The list of all supported versions.
  final List<String>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultVersion': ?defaultVersion,
      'id': ?id,
      'includePreview': ?includePreview,
      'latestVersion': ?latestVersion,
      'location': ?location,
      'versionPrefix': ?versionPrefix,
      'versions': ?versions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultVersion: pulumi.decodeOptional(
        map['defaultVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includePreview: pulumi.decodeOptional(
        map['includePreview'],
        pulumi.decodeBool,
      ),
      latestVersion: pulumi.decodeOptional(
        map['latestVersion'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      versionPrefix: pulumi.decodeOptional(
        map['versionPrefix'],
        pulumi.decodeString,
      ),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
