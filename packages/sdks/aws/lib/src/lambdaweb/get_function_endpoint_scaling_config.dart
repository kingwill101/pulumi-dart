// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionEndpointScalingConfig({
  /// Maximum number of concurrent execution environments.
  required final pulumi.Input<int> maxEnvironments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxEnvironments': maxEnvironments};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxEnvironments: pulumi.decodeInput(
        map['maxEnvironments'],
        pulumi.decodeInt,
      ),
    );
  }
}
