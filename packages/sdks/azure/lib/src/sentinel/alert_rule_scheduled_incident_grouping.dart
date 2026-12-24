// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleScheduledIncidentGrouping({
  /// A list of alert details to group by, only when the `entityMatchingMethod` is `Selected`. Possible values are `DisplayName` and `Severity`.
  final pulumi.Input<List<String>?>? byAlertDetails,

  /// A list of custom details keys to group by, only when the `entityMatchingMethod` is `Selected`. Only keys defined in the `customDetails` may be used.
  final pulumi.Input<List<String>?>? byCustomDetails,

  /// A list of entity types to group by, only when the `entityMatchingMethod` is `Selected`. Possible values are `Account`, `AzureResource`, `CloudApplication`, `DNS`, `File`, `FileHash`, `Host`, `IP`, `Mailbox`, `MailCluster`, `MailMessage`, `Malware`, `Process`, `RegistryKey`, `RegistryValue`, `SecurityGroup`, `SubmissionMail`, `URL`.
  final pulumi.Input<List<String>?>? byEntities,

  /// Enable grouping incidents created from alerts triggered by this Sentinel Scheduled Alert Rule. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The method used to group incidents. Possible values are `AnyAlert`, `Selected` and `AllEntities`. Defaults to `AnyAlert`.
  final pulumi.Input<String?>? entityMatchingMethod,

  /// Limit the group to alerts created within the lookback duration (in ISO 8601 duration format). Defaults to `PT5M`.
  final pulumi.Input<String?>? lookbackDuration,

  /// Whether to re-open closed matching incidents? Defaults to `false`.
  final pulumi.Input<bool?>? reopenClosedIncidents,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'byAlertDetails': ?byAlertDetails,
      'byCustomDetails': ?byCustomDetails,
      'byEntities': ?byEntities,
      'enabled': ?enabled,
      'entityMatchingMethod': ?entityMatchingMethod,
      'lookbackDuration': ?lookbackDuration,
      'reopenClosedIncidents': ?reopenClosedIncidents,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      byAlertDetails: pulumi.decodeOptionalInput(
        map['byAlertDetails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      byCustomDetails: pulumi.decodeOptionalInput(
        map['byCustomDetails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      byEntities: pulumi.decodeOptionalInput(
        map['byEntities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      entityMatchingMethod: pulumi.decodeOptionalInput(
        map['entityMatchingMethod'],
        pulumi.decodeString,
      ),
      lookbackDuration: pulumi.decodeOptionalInput(
        map['lookbackDuration'],
        pulumi.decodeString,
      ),
      reopenClosedIncidents: pulumi.decodeOptionalInput(
        map['reopenClosedIncidents'],
        pulumi.decodeBool,
      ),
    );
  }
}
