// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bedrock_get_inference_profile_get_inference_profile_args_doc}
/// Arguments for getInferenceProfile.
/// {@endtemplate}
/// {@macro pulumi_bedrock_get_inference_profile_get_inference_profile_args_doc}
class const GetInferenceProfileArgs({
  /// Inference Profile identifier.
  required final pulumi.Input<String> inferenceProfileId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferenceProfileId': inferenceProfileId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inferenceProfileId: pulumi.decodeInput(
        map['inferenceProfileId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
