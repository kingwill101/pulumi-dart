// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_inference_token_type_get_inference_token_type_args_doc}
/// Arguments for getInferenceTokenType.
/// {@endtemplate}
/// {@macro pulumi_index_get_inference_token_type_get_inference_token_type_args_doc}
class const GetInferenceTokenTypeArgs({
  /// ID of the Inference Token Type.
  final pulumi.Input<int?>? id,

  /// Name of the Inference Token Type.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
