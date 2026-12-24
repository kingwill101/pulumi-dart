// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AzureDevOps scope connector's environment data
class const AzureDevOpsScopeEnvironmentDataResponse({
  /// The type of the environment data.
  /// Expected value is 'AzureDevOpsScope'.
  required final pulumi.Input<String> environmentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'environmentType': environmentType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentType: pulumi.decodeInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
    );
  }
}
