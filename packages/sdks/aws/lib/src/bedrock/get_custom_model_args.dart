// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bedrock_get_custom_model_get_custom_model_args_doc}
/// Arguments for getCustomModel.
/// {@endtemplate}
/// {@macro pulumi_bedrock_get_custom_model_get_custom_model_args_doc}
class const GetCustomModelArgs({
  /// Name or ARN of the custom model.
  required final pulumi.Input<String> modelId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'modelId': modelId, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
