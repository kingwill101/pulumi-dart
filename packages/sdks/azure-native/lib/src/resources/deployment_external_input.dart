// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Deployment external input for parameterization.
class const DeploymentExternalInput({
  /// External input value.
  required final pulumi.Input<dynamic> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(value: pulumi.decodeInput(map['value'], (value) => value));
  }
}
