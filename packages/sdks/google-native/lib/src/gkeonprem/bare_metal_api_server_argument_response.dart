// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents an arg name-&gt;value pair. Only a subset of customized flags are supported. For the exact format, refer to the [API server documentation](https://kubernetes.io/docs/reference/command-line-tools-reference/kube-apiserver/).
class const BareMetalApiServerArgumentResponse({
  /// The argument name as it appears on the API Server command line, make sure to remove the leading dashes.
  required final pulumi.Input<String> argument,

  /// The value of the arg as it will be passed to the API Server command line.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'argument': argument, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      argument: pulumi.decodeInput(map['argument'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
