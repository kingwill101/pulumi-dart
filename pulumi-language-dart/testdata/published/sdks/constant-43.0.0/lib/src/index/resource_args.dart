// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_resource_args_doc}
/// The set of arguments for Resource.
/// {@endtemplate}
/// {@macro pulumi_index_resource_args_doc}
class ResourceArgs {
  final pulumi.Input<int> count;
  final pulumi.Input<bool> flag;
  final pulumi.Input<String> kind;
  final pulumi.Input<double> ratio;

  /// Creates a new [ResourceArgs].
  /// [count] Required.
  /// [flag] Required.
  /// [kind] Required.
  /// [ratio] Required.
  const ResourceArgs({
    required this.count,
    required this.flag,
    required this.kind,
    required this.ratio,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'flag': flag,
      'kind': kind,
      'ratio': ratio,
    };
  }

  factory ResourceArgs.fromMap(Map<String, dynamic> map) {
    return ResourceArgs(
      count: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['count'])),
      flag: pulumi.Input.fromValue(map['flag'] as bool),
      kind: pulumi.Input.fromValue(map['kind'] as String),
      ratio: pulumi.Input.fromValue((map['ratio'] as num).toDouble()),
    );
  }
}
