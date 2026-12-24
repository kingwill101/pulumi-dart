// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_inference_token_get_inference_token_args_doc}
/// Arguments for getInferenceToken.
/// {@endtemplate}
/// {@macro pulumi_index_get_inference_token_get_inference_token_args_doc}
class const GetInferenceTokenArgs({
  /// ID of the Inference Token.
  final pulumi.Input<int?>? id,

  /// Name of the Inference Token.
  final pulumi.Input<String?>? name,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final pulumi.Input<String?>? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
