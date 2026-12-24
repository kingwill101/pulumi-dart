// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_component_callable_echo_map_args_doc}
/// Arguments for ComponentCallable.echoMap.
/// {@endtemplate}
/// {@macro pulumi_index_component_callable_echo_map_args_doc}
class const ComponentCallableEchoMapArgs({
  required final pulumi.Input<Map<String, String>> stringMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stringMap': stringMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stringMap: pulumi.decodeInput(map['stringMap'], (value) => pulumi.decodeMap(value, pulumi.decodeString)),
    );
  }
}
