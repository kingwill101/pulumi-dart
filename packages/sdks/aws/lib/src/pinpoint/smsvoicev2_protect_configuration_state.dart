// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Smsvoicev2ProtectConfiguration resources.
class const Smsvoicev2ProtectConfigurationState({
  /// Whether the protect configuration is the account default.
  final pulumi.Input<bool?>? accountDefault,

  /// ARN of the protect configuration.
  final pulumi.Input<String?>? arn,

  /// Time when the protect configuration was created, in [RFC3339 format](https://datatracker.ietf.org/doc/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? createdTimestamp,

  /// Whether deletion protection is enabled. When `true`, the protect configuration can't be deleted.
  final pulumi.Input<bool?>? deletionProtectionEnabled,

  /// Map of two-character ISO 3166-1 alpha-2 country codes to protect status for MMS messages. Overrides `mmsDefaultStatus` for the listed countries. Valid values are `ALLOW` and `BLOCK`.
  final pulumi.Input<Map<String, String>?>? mmsCountryRules,

  /// Protect status for every country not listed in `mmsCountryRules`. Valid values are `ALLOW` and `BLOCK`. Defaults to `ALLOW`.
  final pulumi.Input<String?>? mmsDefaultStatus,

  /// Map of two-character ISO 3166-1 alpha-2 country codes to protect status for RCS messages. Overrides `rcsDefaultStatus` for the listed countries. Valid values are `ALLOW` and `BLOCK`.
  final pulumi.Input<Map<String, String>?>? rcsCountryRules,

  /// Protect status for every country not listed in `rcsCountryRules`. Valid values are `ALLOW` and `BLOCK`. Defaults to `ALLOW`.
  final pulumi.Input<String?>? rcsDefaultStatus,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of two-character ISO 3166-1 alpha-2 country codes to protect status for SMS messages. Overrides `smsDefaultStatus` for the listed countries. Valid values are `ALLOW`, `BLOCK`, `FILTER`, and `MONITOR`.
  final pulumi.Input<Map<String, String>?>? smsCountryRules,

  /// Protect status for every country not listed in `smsCountryRules`. Valid values are `ALLOW`, `BLOCK`, `FILTER`, and `MONITOR`. Defaults to `ALLOW`.
  final pulumi.Input<String?>? smsDefaultStatus,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Map of two-character ISO 3166-1 alpha-2 country codes to protect status for voice messages. Overrides `voiceDefaultStatus` for the listed countries. Valid values are `ALLOW` and `BLOCK`.
  final pulumi.Input<Map<String, String>?>? voiceCountryRules,

  /// Protect status for every country not listed in `voiceCountryRules`. Valid values are `ALLOW` and `BLOCK`. Defaults to `ALLOW`.
  ///
  /// &gt; **Note:** Terraform manages the status of every country. Each `*_country_rules` map lists only the countries whose status differs from the default status, so a status equal to the default is not valid. Removing a country from a map resets it to the default status.
  ///
  /// &gt; **Note:** The countries each message type supports differ and are validated by AWS. See [Supported countries and regions](https://docs.aws.amazon.com/sms-voice/latest/userguide/phone-numbers-sms-by-country.html) in the AWS End User Messaging SMS User Guide. `FILTER` and `MONITOR` incur additional charges for AIT risk evaluation. See [Country rule modes](https://docs.aws.amazon.com/sms-voice/latest/userguide/filter-and-monitor-messages.html) for details.
  final pulumi.Input<String?>? voiceDefaultStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountDefault': ?accountDefault,
      'arn': ?arn,
      'createdTimestamp': ?createdTimestamp,
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'mmsCountryRules': ?mmsCountryRules,
      'mmsDefaultStatus': ?mmsDefaultStatus,
      'rcsCountryRules': ?rcsCountryRules,
      'rcsDefaultStatus': ?rcsDefaultStatus,
      'region': ?region,
      'smsCountryRules': ?smsCountryRules,
      'smsDefaultStatus': ?smsDefaultStatus,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'voiceCountryRules': ?voiceCountryRules,
      'voiceDefaultStatus': ?voiceDefaultStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountDefault: pulumi.decodeOptionalInput(
        map['accountDefault'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdTimestamp: pulumi.decodeOptionalInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      deletionProtectionEnabled: pulumi.decodeOptionalInput(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      mmsCountryRules: pulumi.decodeOptionalInput(
        map['mmsCountryRules'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mmsDefaultStatus: pulumi.decodeOptionalInput(
        map['mmsDefaultStatus'],
        pulumi.decodeString,
      ),
      rcsCountryRules: pulumi.decodeOptionalInput(
        map['rcsCountryRules'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      rcsDefaultStatus: pulumi.decodeOptionalInput(
        map['rcsDefaultStatus'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      smsCountryRules: pulumi.decodeOptionalInput(
        map['smsCountryRules'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      smsDefaultStatus: pulumi.decodeOptionalInput(
        map['smsDefaultStatus'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      voiceCountryRules: pulumi.decodeOptionalInput(
        map['voiceCountryRules'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      voiceDefaultStatus: pulumi.decodeOptionalInput(
        map['voiceDefaultStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
