// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_inference_token_get_inference_token_args_doc}
/// Arguments for getInferenceToken.
/// {@endtemplate}
/// {@macro pulumi_index_get_inference_token_get_inference_token_args_doc}
class GetInferenceTokenArgs {
  /// ID of the Inference Token.
  final pulumi.Input<int?>? id;
  /// Name of the Inference Token.
  final pulumi.Input<String?>? name;
  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final pulumi.Input<String?>? withSelector;

  /// Creates a new [GetInferenceTokenArgs].
  /// [id] ID of the Inference Token.
  /// [name] Name of the Inference Token.
  /// [withSelector] Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  const GetInferenceTokenArgs({
    this.id,
    this.name,
    this.withSelector,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'withSelector': ?withSelector,
    };
  }

  factory GetInferenceTokenArgs.fromMap(Map<String, dynamic> map) {
    return GetInferenceTokenArgs(
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      withSelector: (() { final guardedValue = map['withSelector']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
