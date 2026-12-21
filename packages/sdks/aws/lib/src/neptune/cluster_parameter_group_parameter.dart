// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class ClusterParameterGroupParameter {
  /// Valid values are `immediate` and `pending-reboot`. Defaults to `pending-reboot`.
  final pulumi.Input<String?>? applyMethod;
  /// Name of the neptune parameter.
  final pulumi.Input<String> name;
  /// Value of the neptune parameter.
  final pulumi.Input<String> value;

  /// Creates a new [ClusterParameterGroupParameter].
  /// [applyMethod] Valid values are `immediate` and `pending-reboot`. Defaults to `pending-reboot`.
  /// [name] Name of the neptune parameter.
  /// [value] Value of the neptune parameter.
  const ClusterParameterGroupParameter({
    this.applyMethod,
    required this.name,
    required this.value,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyMethod': ?applyMethod,
      'name': name,
      'value': value,
    };
  }

  factory ClusterParameterGroupParameter.fromMap(Map<String, dynamic> map) {
    return ClusterParameterGroupParameter(
      applyMethod: (() { final guardedValue = map['applyMethod']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: pulumi.Input.fromValue(map['name'] as String),
      value: pulumi.Input.fromValue(map['value'] as String),
    );
  }
}
