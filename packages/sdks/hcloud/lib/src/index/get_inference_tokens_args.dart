// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_inference_tokens_get_inference_tokens_args_doc}
/// Arguments for getInferenceTokens.
/// {@endtemplate}
/// {@macro pulumi_index_get_inference_tokens_get_inference_tokens_args_doc}
class GetInferenceTokensArgs {
  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final pulumi.Input<String?>? withSelector;

  /// Creates a new [GetInferenceTokensArgs].
  /// [withSelector] Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  const GetInferenceTokensArgs({
    this.withSelector,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'withSelector': ?withSelector,
    };
  }

  factory GetInferenceTokensArgs.fromMap(Map<String, dynamic> map) {
    return GetInferenceTokensArgs(
      withSelector: (() { final guardedValue = map['withSelector']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
