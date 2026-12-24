// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'component_callable.dart';

/// {@template pulumi_index_echo_map_args_doc}
/// Arguments for echoMap.
/// {@endtemplate}
/// {@macro pulumi_index_echo_map_args_doc}
class const EchoMapArgs({
  required final pulumi.Input<ComponentCallable> self,
  required final pulumi.Input<Map<String, String>> stringMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      '__self__': self,
      'stringMap': stringMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      self: pulumi.decodeInput(map['__self__'], (value) => value as ComponentCallable),
      stringMap: pulumi.decodeInput(map['stringMap'], (value) => pulumi.decodeMap(value, pulumi.decodeString)),
    );
  }
}
