// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_protection_settings_inline_redaction_configuration.dart';

/// Input properties used for looking up and filtering DataProtectionSettings resources.
class const DataProtectionSettingsState({
  /// Additional encryption context for the data protection settings.
  final pulumi.Input<Map<String, String>?>? additionalEncryptionContext,

  /// List of web portal ARNs that this data protection settings resource is associated with.
  final pulumi.Input<List<String>?>? associatedPortalArns,

  /// ARN of the customer managed KMS key.
  final pulumi.Input<String?>? customerManagedKey,

  /// ARN of the data protection settings resource.
  final pulumi.Input<String?>? dataProtectionSettingsArn,

  /// Description of the data protection settings.
  final pulumi.Input<String?>? description,

  /// Display name of the data protection settings.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? displayName,

  /// Inline redaction configuration of the data protection settings. Detailed below.
  final pulumi.Input<DataProtectionSettingsInlineRedactionConfiguration?>?
  inlineRedactionConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEncryptionContext': ?additionalEncryptionContext,
      'associatedPortalArns': ?associatedPortalArns,
      'customerManagedKey': ?customerManagedKey,
      'dataProtectionSettingsArn': ?dataProtectionSettingsArn,
      'description': ?description,
      'displayName': ?displayName,
      'inlineRedactionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataProtectionSettingsInlineRedactionConfiguration,
            Map<String, dynamic>
          >(inlineRedactionConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalEncryptionContext: pulumi.decodeOptionalInput(
        map['additionalEncryptionContext'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      associatedPortalArns: pulumi.decodeOptionalInput(
        map['associatedPortalArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customerManagedKey: pulumi.decodeOptionalInput(
        map['customerManagedKey'],
        pulumi.decodeString,
      ),
      dataProtectionSettingsArn: pulumi.decodeOptionalInput(
        map['dataProtectionSettingsArn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      inlineRedactionConfiguration: pulumi.decodeOptionalObjectInput(
        map['inlineRedactionConfiguration'],
        DataProtectionSettingsInlineRedactionConfiguration.fromMap,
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
