// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BrowserSettings resources.
class const BrowserSettingsState({
  /// Additional encryption context for the browser settings.
  final pulumi.Input<Map<String, String>?>? additionalEncryptionContext,

  /// List of web portal ARNs to associate with the browser settings.
  final pulumi.Input<List<String>?>? associatedPortalArns,

  /// Browser policy for the browser settings. This is a JSON string that defines the browser settings policy.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? browserPolicy,

  /// ARN of the browser settings resource.
  final pulumi.Input<String?>? browserSettingsArn,

  /// ARN of the customer managed KMS key.
  final pulumi.Input<String?>? customerManagedKey,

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
      'browserPolicy': ?browserPolicy,
      'browserSettingsArn': ?browserSettingsArn,
      'customerManagedKey': ?customerManagedKey,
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
      browserPolicy: pulumi.decodeOptionalInput(
        map['browserPolicy'],
        pulumi.decodeString,
      ),
      browserSettingsArn: pulumi.decodeOptionalInput(
        map['browserSettingsArn'],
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
