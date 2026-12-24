// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CodeSigningConfigPolicies({
  /// Code signing configuration policy for deployment validation failure. If you set the policy to `Enforce`, Lambda blocks the deployment request if code-signing validation checks fail. If you set the policy to `Warn`, Lambda allows the deployment and creates a CloudWatch log. Valid values: `Warn`, `Enforce`. Default value: `Warn`.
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
