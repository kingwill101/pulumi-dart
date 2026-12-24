// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentConfiguration({
  /// Whether to enable cross-account visibility for the deployment.
  required final pulumi.Input<bool> enableCrossAccountVisibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableCrossAccountVisibility': enableCrossAccountVisibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableCrossAccountVisibility: pulumi.decodeInput(
        map['enableCrossAccountVisibility'],
        pulumi.decodeBool,
      ),
    );
  }
}
