// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'gradientai_openai_api_key_model.dart';

/// {@template pulumi_index_gradientai_openai_api_key_gradientai_openai_api_key_args_doc}
/// The set of arguments for GradientaiOpenaiApiKey.
/// {@endtemplate}
/// {@macro pulumi_index_gradientai_openai_api_key_gradientai_openai_api_key_args_doc}
class GradientaiOpenaiApiKeyArgs {
  /// The OpenAI API key. This value is stored in state; use `apiKeyWo` to avoid that.
  final pulumi.Input<String?>? apiKey;
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The OpenAI API key as a write-only argument that is never stored in state. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? apiKeyWo;
  /// Version of `apiKeyWo`. Change this value to update the key.
  final pulumi.Input<int?>? apiKeyWoVersion;
  /// Models associated with the OpenAI API key
  final pulumi.Input<List<GradientaiOpenaiApiKeyModel>?>? models;
  /// A name for the API key.
  final pulumi.Input<String?>? name;

  /// Creates a new [GradientaiOpenaiApiKeyArgs].
  /// [apiKey] The OpenAI API key. This value is stored in state; use `apiKeyWo` to avoid that.
  /// [apiKeyWo] **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// [apiKeyWoVersion] Version of `apiKeyWo`. Change this value to update the key.
  /// [models] Models associated with the OpenAI API key
  /// [name] A name for the API key.
  const GradientaiOpenaiApiKeyArgs({
    this.apiKey,
    this.apiKeyWo,
    this.apiKeyWoVersion,
    this.models,
    this.name,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'apiKeyWo': ?apiKeyWo,
      'apiKeyWoVersion': ?apiKeyWoVersion,
      'models': ?pulumi.Input.mapOptionalInputValue<List<GradientaiOpenaiApiKeyModel>, List<Map<String, dynamic>>>(models, (value) => pulumi.Input.encodeList<GradientaiOpenaiApiKeyModel, Map<String, dynamic>>(value, (value) => value.toMap())),
      'name': ?name,
    };
  }

  factory GradientaiOpenaiApiKeyArgs.fromMap(Map<String, dynamic> map) {
    return GradientaiOpenaiApiKeyArgs(
      apiKey: (() { final guardedValue = map['apiKey']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      apiKeyWo: (() { final guardedValue = map['apiKeyWo']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      apiKeyWoVersion: (() { final guardedValue = map['apiKeyWoVersion']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      models: (() { final guardedValue = map['models']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<GradientaiOpenaiApiKeyModel>(guardedValue, (value) => GradientaiOpenaiApiKeyModel.fromMap((value as Map).cast<String, dynamic>()))); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
