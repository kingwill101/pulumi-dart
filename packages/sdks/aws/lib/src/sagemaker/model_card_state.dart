// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_card_security_config.dart';
import 'model_card_timeouts.dart';

/// Input properties used for looking up and filtering ModelCard resources.
class const ModelCardState({
  /// Content of the model card in [model card JSON schema](https://docs.aws.amazon.com/sagemaker/latest/dg/model-cards.html#model-cards-json-schema).
  final pulumi.Input<String?>? content,

  /// ARN of the model card.
  final pulumi.Input<String?>? modelCardArn,

  /// Name of the model card.
  final pulumi.Input<String?>? modelCardName,

  /// Approval status of the model card. Valid values: `Draft`, `PendingReview`, `Approved`, `Archived`.
  final pulumi.Input<String?>? modelCardStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// KMS key to encrypt, decrypt, and re-encrypt model card content. Fields are documented below.
  final pulumi.Input<ModelCardSecurityConfig?>? securityConfig,

  /// A mapping of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ModelCardTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'modelCardArn': ?modelCardArn,
      'modelCardName': ?modelCardName,
      'modelCardStatus': ?modelCardStatus,
      'region': ?region,
      'securityConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ModelCardSecurityConfig,
            Map<String, dynamic>
          >(securityConfig, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ModelCardTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      modelCardArn: pulumi.decodeOptionalInput(
        map['modelCardArn'],
        pulumi.decodeString,
      ),
      modelCardName: pulumi.decodeOptionalInput(
        map['modelCardName'],
        pulumi.decodeString,
      ),
      modelCardStatus: pulumi.decodeOptionalInput(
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ModelCardTimeouts.fromMap,
      ),
    );
  }
}
