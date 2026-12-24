// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_map_args_doc}
/// The set of arguments for Map.
/// {@endtemplate}
/// {@macro pulumi_index_map_args_doc}
class const MapArgs({
  required final pulumi.Input<int> depth,
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'depth': depth,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      depth: pulumi.decodeInput(map['depth'], pulumi.decodeInt),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
