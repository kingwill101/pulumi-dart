// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class ParameterGroupParameter {
  /// "immediate" (default), or "pending-reboot". Some engines can't apply some parameters without a reboot, and you will need to specify "pending-reboot" here.
  final pulumi.Input<String?>? applyMethod;

  /// Name of the DB parameter.
  final pulumi.Input<String> name;

  /// Value of the DB parameter.
  final pulumi.Input<String> value;

  /// Creates a new [ParameterGroupParameter].
  /// [applyMethod] "immediate" (default), or "pending-reboot". Some engines can't apply some parameters without a reboot, and you will need to specify "pending-reboot" here.
  /// [name] Name of the DB parameter.
  /// [value] Value of the DB parameter.
  new({
    pulumi.Input<String?>? applyMethod,
    required this.name,
    required this.value,
  }) : applyMethod = applyMethod ?? pulumi.Input.fromValue('immediate');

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
