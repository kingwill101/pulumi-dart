// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConditionalAccessPolicySessionControls({
  /// Whether application enforced restrictions are enabled. Defaults to `false`.
  ///
  /// &gt; Only Office 365, Exchange Online and Sharepoint Online support application enforced restrictions.
  final pulumi.Input<bool?>? applicationEnforcedRestrictionsEnabled,

  /// Enables cloud app security and specifies the cloud app security policy to use. Possible values are: `blockDownloads`, `mcasConfigured`, `monitorOnly` or `unknownFutureValue`.
  final pulumi.Input<String?>? cloudAppSecurityPolicy,

  /// Disables [resilience defaults](https://learn.microsoft.com/en-us/azure/active-directory/conditional-access/resilience-defaults). Defaults to `false`.
  final pulumi.Input<bool?>? disableResilienceDefaults,

  /// Session control to define whether to persist cookies. Possible values are: `always` or `never`.
  final pulumi.Input<String?>? persistentBrowserMode,

  /// Number of days or hours to enforce sign-in frequency. Required when `signInFrequencyPeriod` is specified.
  final pulumi.Input<int?>? signInFrequency,

  /// Authentication type for enforcing sign-in frequency. Possible values are: `primaryAndSecondaryAuthentication` or `secondaryAuthentication`. Defaults to `primaryAndSecondaryAuthentication`.
  final pulumi.Input<String?>? signInFrequencyAuthenticationType,

  /// The interval to apply to sign-in frequency control. Possible values are: `timeBased` or `everyTime`. Defaults to `timeBased`.
  final pulumi.Input<String?>? signInFrequencyInterval,

  /// The time period to enforce sign-in frequency. Possible values are: `hours` or `days`. Required when `signInFrequencyPeriod` is specified.
  final pulumi.Input<String?>? signInFrequencyPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationEnforcedRestrictionsEnabled':
          ?applicationEnforcedRestrictionsEnabled,
      'cloudAppSecurityPolicy': ?cloudAppSecurityPolicy,
      'disableResilienceDefaults': ?disableResilienceDefaults,
      'persistentBrowserMode': ?persistentBrowserMode,
      'signInFrequency': ?signInFrequency,
      'signInFrequencyAuthenticationType': ?signInFrequencyAuthenticationType,
      'signInFrequencyInterval': ?signInFrequencyInterval,
      'signInFrequencyPeriod': ?signInFrequencyPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationEnforcedRestrictionsEnabled: pulumi.decodeOptionalInput(
        map['applicationEnforcedRestrictionsEnabled'],
        pulumi.decodeBool,
      ),
      cloudAppSecurityPolicy: pulumi.decodeOptionalInput(
        map['cloudAppSecurityPolicy'],
        pulumi.decodeString,
      ),
      disableResilienceDefaults: pulumi.decodeOptionalInput(
        map['disableResilienceDefaults'],
        pulumi.decodeBool,
      ),
      persistentBrowserMode: pulumi.decodeOptionalInput(
        map['persistentBrowserMode'],
        pulumi.decodeString,
      ),
      signInFrequency: pulumi.decodeOptionalInput(
        map['signInFrequency'],
        pulumi.decodeInt,
      ),
      signInFrequencyAuthenticationType: pulumi.decodeOptionalInput(
        map['signInFrequencyAuthenticationType'],
        pulumi.decodeString,
      ),
      signInFrequencyInterval: pulumi.decodeOptionalInput(
        map['signInFrequencyInterval'],
        pulumi.decodeString,
      ),
      signInFrequencyPeriod: pulumi.decodeOptionalInput(
        map['signInFrequencyPeriod'],
        pulumi.decodeString,
      ),
    );
  }
}
