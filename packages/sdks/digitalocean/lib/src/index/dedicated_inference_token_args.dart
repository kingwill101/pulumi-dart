// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_dedicated_inference_token_dedicated_inference_token_args_doc}
/// The set of arguments for DedicatedInferenceToken.
/// {@endtemplate}
/// {@macro pulumi_index_dedicated_inference_token_dedicated_inference_token_args_doc}
class const DedicatedInferenceTokenArgs({
  /// The ID of the dedicated inference endpoint this token belongs to. Changing this forces a new resource.
  required final pulumi.Input<String> dedicatedInferenceId,

  /// A human-readable name for the token. Changing this forces a new resource.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedInferenceId': dedicatedInferenceId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedInferenceId: pulumi.decodeInput(
        map['dedicatedInferenceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
