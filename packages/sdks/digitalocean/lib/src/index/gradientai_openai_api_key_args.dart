// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gradientai_openai_api_key_model.dart';

/// {@template pulumi_index_gradientai_openai_api_key_gradientai_openai_api_key_args_doc}
/// The set of arguments for GradientaiOpenaiApiKey.
/// {@endtemplate}
/// {@macro pulumi_index_gradientai_openai_api_key_gradientai_openai_api_key_args_doc}
class const GradientaiOpenaiApiKeyArgs({
  /// The OpenAI API key. This value is stored in state; use `apiKeyWo` to avoid that.
  final pulumi.Input<String?>? apiKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The OpenAI API key as a write-only argument that is never stored in state. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? apiKeyWo,

  /// Version of `apiKeyWo`. Change this value to update the key.
  final pulumi.Input<int?>? apiKeyWoVersion,

  /// Models associated with the OpenAI API key
  final pulumi.Input<List<GradientaiOpenaiApiKeyModel>?>? models,

  /// A name for the API key.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'apiKeyWo': ?apiKeyWo,
      'apiKeyWoVersion': ?apiKeyWoVersion,
      'models':
          ?pulumi.Input.mapOptionalInputValue<
            List<GradientaiOpenaiApiKeyModel>,
            List<Map<String, dynamic>>
          >(
            models,
            (value) =>
                pulumi.Input.encodeList<
                  GradientaiOpenaiApiKeyModel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      apiKeyWo: pulumi.decodeOptionalInput(
        map['apiKeyWo'],
        pulumi.decodeString,
      ),
      apiKeyWoVersion: pulumi.decodeOptionalInput(
        map['apiKeyWoVersion'],
        pulumi.decodeInt,
      ),
      models: pulumi.decodeOptionalInput(
        map['models'],
        (value) =>
            pulumi.decodeObjectList(value, GradientaiOpenaiApiKeyModel.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
