// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_dedicated_inference_get_dedicated_inference_args_doc}
/// Arguments for getDedicatedInference.
/// {@endtemplate}
/// {@macro pulumi_index_get_dedicated_inference_get_dedicated_inference_args_doc}
class const GetDedicatedInferenceArgs({
  /// The ID of the dedicated inference endpoint.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeString));
  }
}
