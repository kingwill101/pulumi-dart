// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed application deployment policy.
class const ApplicationDeploymentPolicy({
  /// The managed application deployment mode.
  required final pulumi.Input<dynamic> deploymentMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deploymentMode': deploymentMode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentMode: pulumi.decodeInput(
        map['deploymentMode'],
        (value) => value,
      ),
    );
  }
}
