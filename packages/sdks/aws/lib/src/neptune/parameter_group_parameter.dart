// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ParameterGroupParameter({
  /// Apply method of the Neptune parameter. Valid values are `immediate` and `pending-reboot`. Defaults to `pending-reboot`.
  final pulumi.Input<String?>? applyMethod,

  /// Name of the Neptune parameter.
  required final pulumi.Input<String> name,

  /// Value of the Neptune parameter.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyMethod': ?applyMethod,
      'name': name,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyMethod: pulumi.decodeOptionalInput(
        map['applyMethod'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
