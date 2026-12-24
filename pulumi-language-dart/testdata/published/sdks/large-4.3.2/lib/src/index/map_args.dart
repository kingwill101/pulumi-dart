// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_map_args_doc}
/// The set of arguments for Map.
/// {@endtemplate}
/// {@macro pulumi_index_map_args_doc}
class MapArgs {
  final pulumi.Input<int> depth;
  final pulumi.Input<String> value;

  /// Creates a new [MapArgs].
  /// [depth] Required.
  /// [value] Required.
  const MapArgs({
    required this.depth,
    required this.value,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'depth': depth,
      'value': value,
    };
  }

  factory MapArgs.fromMap(Map<String, dynamic> map) {
    return MapArgs(
      depth: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['depth'])),
      value: pulumi.Input.fromValue(map['value'] as String),
    );
  }
}
