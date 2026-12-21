// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Smsvoicev2ProtectConfiguration resources.
class Smsvoicev2ProtectConfigurationState {
  /// Whether the protect configuration is the account default.
  final pulumi.Input<bool?>? accountDefault;
  /// ARN of the protect configuration.
  final pulumi.Input<String?>? arn;
  /// Time when the protect configuration was created, in [RFC3339 format](https://datatracker.ietf.org/doc/html/rfc3339#section-5.8).
  final pulumi.Input<String?>? createdTimestamp;
  /// Whether deletion protection is enabled. When `true`, the protect configuration can't be deleted.
  final pulumi.Input<bool?>? deletionProtectionEnabled;
  /// Map of two-character ISO 3166-1 alpha-2 country codes to protect status for MMS messages. Overrides `mmsDefaultStatus` for the listed countries. Valid values are `ALLOW` and `BLOCK`.
  final pulumi.Input<Map<String, String>?>? mmsCountryRules;
  /// Protect status for every country not listed in `mmsCountryRules`. Valid values are `ALLOW` and `BLOCK`. Defaults to `ALLOW`.
  final pulumi.Input<String?>? mmsDefaultStatus;
  /// Map of two-character ISO 3166-1 alpha-2 country codes to protect status for RCS messages. Overrides `rcsDefaultStatus` for the listed countries. Valid values are `ALLOW` and `BLOCK`.
  final pulumi.Input<Map<String, String>?>? rcsCountryRules;
  /// Protect status for every country not listed in `rcsCountryRules`. Valid values are `ALLOW` and `BLOCK`. Defaults to `ALLOW`.
  final pulumi.Input<String?>? rcsDefaultStatus;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Map of two-character ISO 3166-1 alpha-2 country codes to protect status for SMS messages. Overrides `smsDefaultStatus` for the listed countries. Valid values are `ALLOW`, `BLOCK`, `FILTER`, and `MONITOR`.
  final pulumi.Input<Map<String, String>?>? smsCountryRules;
  /// Protect status for every country not listed in `smsCountryRules`. Valid values are `ALLOW`, `BLOCK`, `FILTER`, and `MONITOR`. Defaults to `ALLOW`.
  final pulumi.Input<String?>? smsDefaultStatus;
  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;
  /// Map of two-character ISO 3166-1 alpha-2 country codes to protect status for voice messages. Overrides `voiceDefaultStatus` for the listed countries. Valid values are `ALLOW` and `BLOCK`.
  final pulumi.Input<Map<String, String>?>? voiceCountryRules;
  /// Protect status for every country not listed in `voiceCountryRules`. Valid values are `ALLOW` and `BLOCK`. Defaults to `ALLOW`.
  ///
  /// &gt; **Note:** Terraform manages the status of every country. Each `*_country_rules` map lists only the countries whose status differs from the default status, so a status equal to the default is not valid. Removing a country from a map resets it to the default status.
  ///
  /// &gt; **Note:** The countries each message type supports differ and are validated by AWS. See [Supported countries and regions](https://docs.aws.amazon.com/sms-voice/latest/userguide/phone-numbers-sms-by-country.html) in the AWS End User Messaging SMS User Guide. `FILTER` and `MONITOR` incur additional charges for AIT risk evaluation. See [Country rule modes](https://docs.aws.amazon.com/sms-voice/latest/userguide/filter-and-monitor-messages.html) for details.
  final pulumi.Input<String?>? voiceDefaultStatus;

  /// Creates a new [Smsvoicev2ProtectConfigurationState].
  /// [accountDefault] Whether the protect configuration is the account default.
  /// [arn] ARN of the protect configuration.
  /// [createdTimestamp] Time when the protect configuration was created, in [RFC3339 format](https://datatracker.ietf.org/doc/html/rfc3339#section-5.8).
  /// [deletionProtectionEnabled] Whether deletion protection is enabled. When `true`, the protect configuration can't be deleted.
  /// [mmsCountryRules] Map of two-character ISO 3166-1 alpha-2 country codes to protect status for MMS messages. Overrides `mmsDefaultStatus` for the listed countries. Valid values are `ALLOW` and `BLOCK`.
  /// [mmsDefaultStatus] Protect status for every country not listed in `mmsCountryRules`. Valid values are `ALLOW` and `BLOCK`. Defaults to `ALLOW`.
  /// [rcsCountryRules] Map of two-character ISO 3166-1 alpha-2 country codes to protect status for RCS messages. Overrides `rcsDefaultStatus` for the listed countries. Valid values are `ALLOW` and `BLOCK`.
  /// [rcsDefaultStatus] Protect status for every country not listed in `rcsCountryRules`. Valid values are `ALLOW` and `BLOCK`. Defaults to `ALLOW`.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [smsCountryRules] Map of two-character ISO 3166-1 alpha-2 country codes to protect status for SMS messages. Overrides `smsDefaultStatus` for the listed countries. Valid values are `ALLOW`, `BLOCK`, `FILTER`, and `MONITOR`.
  /// [smsDefaultStatus] Protect status for every country not listed in `smsCountryRules`. Valid values are `ALLOW`, `BLOCK`, `FILTER`, and `MONITOR`. Defaults to `ALLOW`.
  /// [tags] Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  /// [voiceCountryRules] Map of two-character ISO 3166-1 alpha-2 country codes to protect status for voice messages. Overrides `voiceDefaultStatus` for the listed countries. Valid values are `ALLOW` and `BLOCK`.
  /// [voiceDefaultStatus] Protect status for every country not listed in `voiceCountryRules`. Valid values are `ALLOW` and `BLOCK`. Defaults to `ALLOW`.
  const Smsvoicev2ProtectConfigurationState({
    this.accountDefault,
    this.arn,
    this.createdTimestamp,
    this.deletionProtectionEnabled,
    this.mmsCountryRules,
    this.mmsDefaultStatus,
    this.rcsCountryRules,
    this.rcsDefaultStatus,
    this.region,
    this.smsCountryRules,
    this.smsDefaultStatus,
    this.tags,
    this.tagsAll,
    this.voiceCountryRules,
    this.voiceDefaultStatus,
  });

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

  factory Smsvoicev2ProtectConfigurationState.fromMap(Map<String, dynamic> map) {
    return Smsvoicev2ProtectConfigurationState(
      accountDefault: (() { final guardedValue = map['accountDefault']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      createdTimestamp: (() { final guardedValue = map['createdTimestamp']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      deletionProtectionEnabled: (() { final guardedValue = map['deletionProtectionEnabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      mmsCountryRules: (() { final guardedValue = map['mmsCountryRules']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      mmsDefaultStatus: (() { final guardedValue = map['mmsDefaultStatus']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      rcsCountryRules: (() { final guardedValue = map['rcsCountryRules']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      rcsDefaultStatus: (() { final guardedValue = map['rcsDefaultStatus']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      smsCountryRules: (() { final guardedValue = map['smsCountryRules']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      smsDefaultStatus: (() { final guardedValue = map['smsDefaultStatus']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      tagsAll: (() { final guardedValue = map['tagsAll']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      voiceCountryRules: (() { final guardedValue = map['voiceCountryRules']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      voiceDefaultStatus: (() { final guardedValue = map['voiceDefaultStatus']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
