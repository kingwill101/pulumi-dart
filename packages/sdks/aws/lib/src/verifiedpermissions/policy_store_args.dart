// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_store_validation_settings.dart';

/// {@template pulumi_verifiedpermissions_policy_store_policy_store_args_doc}
/// The set of arguments for PolicyStore.
/// {@endtemplate}
/// {@macro pulumi_verifiedpermissions_policy_store_policy_store_args_doc}
class const PolicyStoreArgs({
  /// Whether the policy store can be deleted. If enabled, the policy store can't be deleted. Valid Values: `ENABLED`, `DISABLED`. Default value: `DISABLED`.
  final pulumi.Input<String?>? deletionProtection,

  /// Description of the Policy Store.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Validation settings for the policy store. See Validation Settings below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<PolicyStoreValidationSettings> validationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionProtection': ?deletionProtection,
      'description': ?description,
      'region': ?region,
      'tags': ?tags,
      'validationSettings':
          pulumi.Input.mapInputValue<
            PolicyStoreValidationSettings,
            Map<String, dynamic>
          >(validationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      validationSettings: pulumi.decodeObjectInput(
        map['validationSettings'],
        PolicyStoreValidationSettings.fromMap,
      ),
    );
  }
}
