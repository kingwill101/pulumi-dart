// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DaemonTaskDefinitionContainerDefinitionSystemControl({
  /// Namespaced kernel parameter to set a value for.
  final pulumi.Input<String?>? namespace,

  /// Value for the namespaced kernel parameter.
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
