// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrameworkDeploymentCloudControlDeploymentReference({
  /// (Output)
  /// The name of the CloudControlDeployment. The format is:
  /// {parent}/locations/{location}/cloudControlDeployments/{cloud_control_deployment_id}
  final pulumi.Input<String?>? cloudControlDeployment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cloudControlDeployment': ?cloudControlDeployment};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudControlDeployment: pulumi.decodeOptionalInput(
        map['cloudControlDeployment'],
        pulumi.decodeString,
      ),
    );
  }
}
