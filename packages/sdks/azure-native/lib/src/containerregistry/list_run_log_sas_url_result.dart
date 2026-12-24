// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listRunLogSasUrl.
class const ListRunLogSasUrlResult({
  /// The link to logs in registry for a run on a azure container registry.
  final String? logArtifactLink,

  /// The link to logs for a run on a azure container registry.
  final String? logLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logArtifactLink': ?logArtifactLink,
      'logLink': ?logLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logArtifactLink: pulumi.decodeOptional(
        map['logArtifactLink'],
        pulumi.decodeString,
      ),
      logLink: pulumi.decodeOptional(map['logLink'], pulumi.decodeString),
    );
  }
}
