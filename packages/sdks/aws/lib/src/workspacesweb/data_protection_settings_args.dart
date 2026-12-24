// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_protection_settings_inline_redaction_configuration.dart';

/// {@template pulumi_workspacesweb_data_protection_settings_data_protection_settings_args_doc}
/// The set of arguments for DataProtectionSettings.
/// {@endtemplate}
/// {@macro pulumi_workspacesweb_data_protection_settings_data_protection_settings_args_doc}
class const DataProtectionSettingsArgs({
  /// Additional encryption context for the data protection settings.
  final pulumi.Input<Map<String, String>?>? additionalEncryptionContext,

  /// ARN of the customer managed KMS key.
  final pulumi.Input<String?>? customerManagedKey,

  /// Description of the data protection settings.
  final pulumi.Input<String?>? description,

  /// Display name of the data protection settings.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> displayName,

  /// Inline redaction configuration of the data protection settings. Detailed below.
  final pulumi.Input<DataProtectionSettingsInlineRedactionConfiguration?>?
  inlineRedactionConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEncryptionContext': ?additionalEncryptionContext,
      'customerManagedKey': ?customerManagedKey,
      'description': ?description,
      'displayName': displayName,
      'inlineRedactionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataProtectionSettingsInlineRedactionConfiguration,
            Map<String, dynamic>
          >(inlineRedactionConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalEncryptionContext: pulumi.decodeOptionalInput(
        map['additionalEncryptionContext'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customerManagedKey: pulumi.decodeOptionalInput(
        map['customerManagedKey'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      inlineRedactionConfiguration: pulumi.decodeOptionalObjectInput(
        map['inlineRedactionConfiguration'],
        DataProtectionSettingsInlineRedactionConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
