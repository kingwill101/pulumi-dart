// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_store_validation_settings.dart';

/// Input properties used for looking up and filtering PolicyStore resources.
class const PolicyStoreState({
  /// ARN of the Policy Store.
  final pulumi.Input<String?>? arn,

  /// Whether the policy store can be deleted. If enabled, the policy store can't be deleted. Valid Values: `ENABLED`, `DISABLED`. Default value: `DISABLED`.
  final pulumi.Input<String?>? deletionProtection,

  /// Description of the Policy Store.
  final pulumi.Input<String?>? description,

  /// ID of the Policy Store.
  final pulumi.Input<String?>? policyStoreId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Validation settings for the policy store. See Validation Settings below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<PolicyStoreValidationSettings?>? validationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'policyStoreId': ?policyStoreId,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'validationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyStoreValidationSettings,
            Map<String, dynamic>
          >(validationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      policyStoreId: pulumi.decodeOptionalInput(
        map['policyStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validationSettings: pulumi.decodeOptionalObjectInput(
        map['validationSettings'],
        PolicyStoreValidationSettings.fromMap,
      ),
    );
  }
}
