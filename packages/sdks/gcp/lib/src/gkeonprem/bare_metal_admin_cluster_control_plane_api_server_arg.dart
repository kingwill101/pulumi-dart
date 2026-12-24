// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BareMetalAdminClusterControlPlaneApiServerArg({
  /// The argument name as it appears on the API Server command line please make sure to remove the leading dashes.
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
