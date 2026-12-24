// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FunctionRevisionBuildConfigRuntimeConfig({
  /// Runtime identifier for the web function, e.g. `nodejs24.x`.
  required final pulumi.Input<String> runtime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'runtime': runtime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      runtime: pulumi.decodeInput(map['runtime'], pulumi.decodeString),
    );
  }
}
