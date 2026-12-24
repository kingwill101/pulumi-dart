// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SystemControl({
  /// The namespaced kernel parameter name.
  final pulumi.Input<String?>? namespace,

  /// The value assigned to the parameter.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespace': ?namespace, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
