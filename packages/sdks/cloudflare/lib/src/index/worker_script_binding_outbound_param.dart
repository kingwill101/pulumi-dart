// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class WorkerScriptBindingOutboundParam {
  /// Name of the parameter.
  final pulumi.Input<String> name;

  /// Creates a new [WorkerScriptBindingOutboundParam].
  /// [name] Name of the parameter.
  const WorkerScriptBindingOutboundParam({
    required this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
    };
  }

  factory WorkerScriptBindingOutboundParam.fromMap(Map<String, dynamic> map) {
    return WorkerScriptBindingOutboundParam(
      name: pulumi.Input.fromValue(map['name'] as String),
    );
  }
}
