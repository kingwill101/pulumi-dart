// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_card_security_config.dart';
import 'model_card_timeouts.dart';

/// {@template pulumi_sagemaker_model_card_model_card_args_doc}
/// The set of arguments for ModelCard.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_model_card_model_card_args_doc}
class const ModelCardArgs({
  /// Content of the model card in [model card JSON schema](https://docs.aws.amazon.com/sagemaker/latest/dg/model-cards.html#model-cards-json-schema).
  required final pulumi.Input<String> content,

  /// Name of the model card.
  required final pulumi.Input<String> modelCardName,

  /// Approval status of the model card. Valid values: `Draft`, `PendingReview`, `Approved`, `Archived`.
  required final pulumi.Input<String> modelCardStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// KMS key to encrypt, decrypt, and re-encrypt model card content. Fields are documented below.
  final pulumi.Input<ModelCardSecurityConfig?>? securityConfig,

  /// A mapping of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ModelCardTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'modelCardName': modelCardName,
      'modelCardStatus': modelCardStatus,
      'region': ?region,
      'securityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ModelCardSecurityConfig,
            Map<String, dynamic>
          >(securityConfig, (value) => value.toMap()),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ModelCardTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      modelCardName: pulumi.decodeInput(
        map['modelCardName'],
        pulumi.decodeString,
      ),
      modelCardStatus: pulumi.decodeInput(
        map['modelCardStatus'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityConfig: pulumi.decodeOptionalObjectInput(
        map['securityConfig'],
        ModelCardSecurityConfig.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ModelCardTimeouts.fromMap,
      ),
    );
  }
}
