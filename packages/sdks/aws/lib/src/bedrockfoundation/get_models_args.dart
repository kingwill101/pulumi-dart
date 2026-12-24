// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bedrockfoundation_get_models_get_models_args_doc}
/// Arguments for getModels.
/// {@endtemplate}
/// {@macro pulumi_bedrockfoundation_get_models_get_models_args_doc}
class const GetModelsArgs({
  /// Customization type to filter on. Valid values are `FINE_TUNING`, `CONTINUED_PRE_TRAINING`, and `DISTILLATION`.
  final pulumi.Input<String?>? byCustomizationType,

  /// Inference type to filter on. Valid values are `ON_DEMAND` and `PROVISIONED`.
  final pulumi.Input<String?>? byInferenceType,

  /// Output modality to filter on. Valid values are `TEXT`, `IMAGE`, and `EMBEDDING`.
  final pulumi.Input<String?>? byOutputModality,

  /// Model provider to filter on.
  final pulumi.Input<String?>? byProvider,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'byCustomizationType': ?byCustomizationType,
      'byInferenceType': ?byInferenceType,
      'byOutputModality': ?byOutputModality,
      'byProvider': ?byProvider,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      byCustomizationType: pulumi.decodeOptionalInput(
        map['byCustomizationType'],
        pulumi.decodeString,
      ),
      byInferenceType: pulumi.decodeOptionalInput(
        map['byInferenceType'],
        pulumi.decodeString,
      ),
      byOutputModality: pulumi.decodeOptionalInput(
        map['byOutputModality'],
        pulumi.decodeString,
      ),
      byProvider: pulumi.decodeOptionalInput(
        map['byProvider'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
