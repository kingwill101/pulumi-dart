// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_access_settings_ip_rule.dart';

/// {@template pulumi_workspacesweb_ip_access_settings_ip_access_settings_args_doc}
/// The set of arguments for IpAccessSettings.
/// {@endtemplate}
/// {@macro pulumi_workspacesweb_ip_access_settings_ip_access_settings_args_doc}
class const IpAccessSettingsArgs({
  /// Additional encryption context for the IP access settings.
  final pulumi.Input<Map<String, String>?>? additionalEncryptionContext,

  /// ARN of the customer managed KMS key.
  final pulumi.Input<String?>? customerManagedKey,

  /// Description of the IP access settings.
  final pulumi.Input<String?>? description,

  /// Display name of the IP access settings.
  required final pulumi.Input<String> displayName,

  /// IP rules of the IP access settings. See `ipRule` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<IpAccessSettingsIpRule>> ipRules,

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
      'ipRules':
          pulumi.Input.mapInputValue<
            List<IpAccessSettingsIpRule>,
            List<Map<String, dynamic>>
          >(
            ipRules,
            (value) =>
                pulumi.Input.encodeList<
                  IpAccessSettingsIpRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      ipRules: pulumi.decodeInput(
        map['ipRules'],
        (value) =>
            pulumi.decodeObjectList(value, IpAccessSettingsIpRule.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
