// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'component_callable.dart';

/// {@template pulumi_index_echo_map_args_doc}
/// Arguments for echoMap.
/// {@endtemplate}
/// {@macro pulumi_index_echo_map_args_doc}
class EchoMapArgs {
  final pulumi.Input<ComponentCallable> self;
  final pulumi.Input<Map<String, String>> stringMap;

  /// Creates a new [EchoMapArgs].
  /// [self] Required.
  /// [stringMap] Required.
  const EchoMapArgs({
    required this.self,
    required this.stringMap,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      '__self__': self,
      'stringMap': stringMap,
    };
  }

  factory EchoMapArgs.fromMap(Map<String, dynamic> map) {
    return EchoMapArgs(
      self: pulumi.Input.fromValue(map['__self__'] as ComponentCallable),
      stringMap: pulumi.Input.fromValue((map['stringMap'] as Map).cast<String, String>()),
    );
  }
}
