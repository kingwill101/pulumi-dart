// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDeviceDeploymentGroupsListResultVersionConfig({
  /// The target environment for the client version (e.g., windows, macos).
  required final pulumi.Input<String> targetEnvironment,

  /// The specific client version to deploy.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetEnvironment': targetEnvironment,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetEnvironment: pulumi.decodeInput(
        map['targetEnvironment'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
