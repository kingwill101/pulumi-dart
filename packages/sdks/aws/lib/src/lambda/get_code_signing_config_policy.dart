// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCodeSigningConfigPolicy({
  /// Code signing configuration policy for deployment validation failure. Valid values: `Warn`, `Enforce`.
  required final pulumi.Input<String> untrustedArtifactOnDeployment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'untrustedArtifactOnDeployment': untrustedArtifactOnDeployment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      untrustedArtifactOnDeployment: pulumi.decodeInput(
        map['untrustedArtifactOnDeployment'],
        pulumi.decodeString,
      ),
    );
  }
}
