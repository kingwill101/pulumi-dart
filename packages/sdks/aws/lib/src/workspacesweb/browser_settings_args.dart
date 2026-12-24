// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workspacesweb_browser_settings_browser_settings_args_doc}
/// The set of arguments for BrowserSettings.
/// {@endtemplate}
/// {@macro pulumi_workspacesweb_browser_settings_browser_settings_args_doc}
class const BrowserSettingsArgs({
  /// Additional encryption context for the browser settings.
  final pulumi.Input<Map<String, String>?>? additionalEncryptionContext,

  /// Browser policy for the browser settings. This is a JSON string that defines the browser settings policy.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> browserPolicy,

  /// ARN of the customer managed KMS key.
  final pulumi.Input<String?>? customerManagedKey,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalEncryptionContext': ?additionalEncryptionContext,
      'browserPolicy': browserPolicy,
      'customerManagedKey': ?customerManagedKey,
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
      browserPolicy: pulumi.decodeInput(
        map['browserPolicy'],
        pulumi.decodeString,
      ),
      customerManagedKey: pulumi.decodeOptionalInput(
        map['customerManagedKey'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
