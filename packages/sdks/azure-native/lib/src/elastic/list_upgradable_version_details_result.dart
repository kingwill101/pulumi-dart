// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listUpgradableVersionDetails.
class const ListUpgradableVersionDetailsResult({
  /// Current version of the elastic monitor
  final String? currentVersion,

  /// Stack Versions that this version can upgrade to
  final List<String>? upgradableVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentVersion': ?currentVersion,
      'upgradableVersions': ?upgradableVersions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentVersion: pulumi.decodeOptional(
        map['currentVersion'],
        pulumi.decodeString,
      ),
      upgradableVersions: pulumi.decodeOptional(
        map['upgradableVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
