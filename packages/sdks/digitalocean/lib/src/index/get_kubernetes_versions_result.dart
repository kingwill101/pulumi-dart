// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKubernetesVersions.
class const GetKubernetesVersionsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The most recent version available.
  final String? latestVersion,

  /// A list of available versions.
  final List<String>? validVersions,
  final String? versionPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'latestVersion': ?latestVersion,
      'validVersions': ?validVersions,
      'versionPrefix': ?versionPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      latestVersion: pulumi.decodeOptional(
        map['latestVersion'],
        pulumi.decodeString,
      ),
      validVersions: pulumi.decodeOptional(
        map['validVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versionPrefix: pulumi.decodeOptional(
        map['versionPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
