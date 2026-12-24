// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_component_callable_echo_map_args_doc}
/// Arguments for ComponentCallable.echoMap.
/// {@endtemplate}
/// {@macro pulumi_index_component_callable_echo_map_args_doc}
class ComponentCallableEchoMapArgs {
  final pulumi.Input<Map<String, String>> stringMap;

  /// Creates a new [ComponentCallableEchoMapArgs].
  /// [stringMap] Required.
  const ComponentCallableEchoMapArgs({
    required this.stringMap,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stringMap': stringMap,
    };
  }

  factory ComponentCallableEchoMapArgs.fromMap(Map<String, dynamic> map) {
    return ComponentCallableEchoMapArgs(
      stringMap: pulumi.Input.fromValue((map['stringMap'] as Map).cast<String, String>()),
    );
  }
}
