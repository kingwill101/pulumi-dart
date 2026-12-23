// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class WorkersScriptBindingOutboundParam {
  /// Name of the parameter.
  final pulumi.Input<String> name;

  /// Creates a new [WorkersScriptBindingOutboundParam].
  /// [name] Name of the parameter.
  const WorkersScriptBindingOutboundParam({
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
    };
  }

  factory WorkersScriptBindingOutboundParam.fromMap(Map<String, dynamic> map) {
    return WorkersScriptBindingOutboundParam(
      name: pulumi.Input.fromValue(map['name'] as String),
    );
  }
}
