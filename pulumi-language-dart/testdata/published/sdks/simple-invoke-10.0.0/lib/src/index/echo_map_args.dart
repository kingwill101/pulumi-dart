// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_echo_map_args_doc}
/// Arguments for echoMap.
/// {@endtemplate}
/// {@macro pulumi_index_echo_map_args_doc}
class EchoMapArgs {
  final pulumi.Input<Map<String, String>> stringMap;

  /// Creates a new [EchoMapArgs].
  /// [stringMap] Required.
  const EchoMapArgs({
    required this.stringMap,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stringMap': stringMap,
    };
  }

  factory EchoMapArgs.fromMap(Map<String, dynamic> map) {
    return EchoMapArgs(
      stringMap: pulumi.Input.fromValue((map['stringMap'] as Map).cast<String, String>()),
    );
  }
}
