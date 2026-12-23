// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_inference_token_type_get_inference_token_type_args_doc}
/// Arguments for getInferenceTokenType.
/// {@endtemplate}
/// {@macro pulumi_index_get_inference_token_type_get_inference_token_type_args_doc}
class GetInferenceTokenTypeArgs {
  /// ID of the Inference Token Type.
  final pulumi.Input<int?>? id;
  /// Name of the Inference Token Type.
  final pulumi.Input<String?>? name;

  /// Creates a new [GetInferenceTokenTypeArgs].
  /// [id] ID of the Inference Token Type.
  /// [name] Name of the Inference Token Type.
  const GetInferenceTokenTypeArgs({
    this.id,
    this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
    };
  }

  factory GetInferenceTokenTypeArgs.fromMap(Map<String, dynamic> map) {
    return GetInferenceTokenTypeArgs(
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
