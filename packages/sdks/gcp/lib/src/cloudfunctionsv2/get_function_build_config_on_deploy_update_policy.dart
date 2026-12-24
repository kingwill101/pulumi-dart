// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionBuildConfigOnDeployUpdatePolicy({
  /// The runtime version which was used during latest function deployment.
  required final pulumi.Input<String> runtimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'runtimeVersion': runtimeVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
