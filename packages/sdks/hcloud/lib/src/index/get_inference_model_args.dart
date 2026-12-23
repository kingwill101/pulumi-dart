// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_inference_model_get_inference_model_args_doc}
/// Arguments for getInferenceModel.
/// {@endtemplate}
/// {@macro pulumi_index_get_inference_model_get_inference_model_args_doc}
class GetInferenceModelArgs {
  /// ID of the Inference Model.
  final pulumi.Input<int?>? id;
  /// Name of the Inference Model.
  final pulumi.Input<String?>? name;

  /// Creates a new [GetInferenceModelArgs].
  /// [id] ID of the Inference Model.
  /// [name] Name of the Inference Model.
  const GetInferenceModelArgs({
    this.id,
    this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
    };
  }

  factory GetInferenceModelArgs.fromMap(Map<String, dynamic> map) {
    return GetInferenceModelArgs(
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
