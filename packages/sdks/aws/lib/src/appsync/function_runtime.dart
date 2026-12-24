// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionRuntime({
  /// Name of the runtime to use. Currently, the only allowed value is `APPSYNC_JS`.
  required final pulumi.Input<String> name,

  /// Version of the runtime to use. Currently, the only allowed version is `1.0.0`.
  required final pulumi.Input<String> runtimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'runtimeVersion': runtimeVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
