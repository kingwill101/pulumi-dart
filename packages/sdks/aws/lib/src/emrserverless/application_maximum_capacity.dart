// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationMaximumCapacity({
  /// The maximum allowed CPU for an application.
  required final pulumi.Input<String> cpu,

  /// The maximum allowed disk for an application.
  final pulumi.Input<String?>? disk,

  /// The maximum allowed resources for an application.
  required final pulumi.Input<String> memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': cpu, 'disk': ?disk, 'memory': memory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeString),
      disk: pulumi.decodeOptionalInput(map['disk'], pulumi.decodeString),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeString),
    );
  }
}
