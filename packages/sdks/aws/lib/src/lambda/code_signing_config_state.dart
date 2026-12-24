// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'code_signing_config_allowed_publishers.dart';
import 'code_signing_config_policies.dart';

/// Input properties used for looking up and filtering CodeSigningConfig resources.
class const CodeSigningConfigState({
  /// Configuration block of allowed publishers as signing profiles for this code signing configuration. See below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<CodeSigningConfigAllowedPublishers?>? allowedPublishers,

  /// ARN of the code signing configuration.
  final pulumi.Input<String?>? arn,

  /// Unique identifier for the code signing configuration.
  final pulumi.Input<String?>? configId,

  /// Descriptive name for this code signing configuration.
  final pulumi.Input<String?>? description,

  /// Date and time that the code signing configuration was last modified.
  final pulumi.Input<String?>? lastModified,

  /// Configuration block of code signing policies that define the actions to take if the validation checks fail. See below.
  final pulumi.Input<CodeSigningConfigPolicies?>? policies,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the object. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedPublishers':
          ?pulumi.Input.mapOptionalInputValue<
            CodeSigningConfigAllowedPublishers,
            Map<String, dynamic>
          >(allowedPublishers, (value) => value.toMap()),
      'arn': ?arn,
      'configId': ?configId,
      'description': ?description,
      'lastModified': ?lastModified,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            CodeSigningConfigPolicies,
            Map<String, dynamic>
          >(policies, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedPublishers: pulumi.decodeOptionalObjectInput(
        map['allowedPublishers'],
        CodeSigningConfigAllowedPublishers.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configId: pulumi.decodeOptionalInput(
        map['configId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptionalObjectInput(
        map['policies'],
        CodeSigningConfigPolicies.fromMap,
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
    );
  }
}
