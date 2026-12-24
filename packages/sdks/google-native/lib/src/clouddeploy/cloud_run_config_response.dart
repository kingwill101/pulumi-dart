// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CloudRunConfig contains the Cloud Run runtime configuration.
class const CloudRunConfigResponse({
  /// Whether Cloud Deploy should update the traffic stanza in a Cloud Run Service on the user's behalf to facilitate traffic splitting. This is required to be true for CanaryDeployments, but optional for CustomCanaryDeployments.
  required final pulumi.Input<bool> automaticTrafficControl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticTrafficControl': automaticTrafficControl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticTrafficControl: pulumi.decodeInput(
        map['automaticTrafficControl'],
        pulumi.decodeBool,
      ),
    );
  }
}
