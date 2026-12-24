// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_echo_map_args_doc}
/// Arguments for echoMap.
/// {@endtemplate}
/// {@macro pulumi_index_echo_map_args_doc}
class const EchoMapArgs({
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
