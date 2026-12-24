// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listArtifactManifestCredential.
class const ListArtifactManifestCredentialResult({
  /// The credential type.
  final String? credentialType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'credentialType': ?credentialType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialType: pulumi.decodeOptional(
        map['credentialType'],
        pulumi.decodeString,
      ),
    );
  }
}
