// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listQnAMakerEndpointKey.
class const ListQnAMakerEndpointKeyResult({
  /// Current version of runtime.
  final String? installedVersion,

  /// Latest version of runtime.
  final String? lastStableVersion,

  /// Primary Access Key.
  final String? primaryEndpointKey,

  /// Secondary Access Key.
  final String? secondaryEndpointKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'installedVersion': ?installedVersion,
      'lastStableVersion': ?lastStableVersion,
      'primaryEndpointKey': ?primaryEndpointKey,
      'secondaryEndpointKey': ?secondaryEndpointKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installedVersion: pulumi.decodeOptional(
        map['installedVersion'],
        pulumi.decodeString,
      ),
      lastStableVersion: pulumi.decodeOptional(
        map['lastStableVersion'],
        pulumi.decodeString,
      ),
      primaryEndpointKey: pulumi.decodeOptional(
        map['primaryEndpointKey'],
        pulumi.decodeString,
      ),
      secondaryEndpointKey: pulumi.decodeOptional(
        map['secondaryEndpointKey'],
        pulumi.decodeString,
      ),
    );
  }
}
