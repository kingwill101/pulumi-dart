// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseThreatDetectionPolicy({
  /// Specifies a list of alerts which should be disabled. Possible values include `Access_Anomaly`, `Sql_Injection` and `Sql_Injection_Vulnerability`.
  final pulumi.Input<List<String>?>? disabledAlerts,

  /// Should the account administrators be emailed when this alert is triggered? Possible values are `Enabled` or `Disabled`. Defaults to `Disabled`.
  final pulumi.Input<String?>? emailAccountAdmins,

  /// A list of email addresses which alerts should be sent to.
  final pulumi.Input<List<String>?>? emailAddresses,

  /// Specifies the number of days to keep in the Threat Detection audit logs.
  final pulumi.Input<int?>? retentionDays,

  /// The State of the Policy. Possible values are `Enabled` or `Disabled`. Defaults to `Disabled`.
  final pulumi.Input<String?>? state,

  /// Specifies the identifier key of the Threat Detection audit storage account. Required if `state` is `Enabled`.
  final pulumi.Input<String?>? storageAccountAccessKey,

  /// Specifies the blob storage endpoint (e.g. &lt;https://example.blob.core.windows.net&gt;). This blob storage will hold all Threat Detection audit logs. Required if `state` is `Enabled`.
  final pulumi.Input<String?>? storageEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledAlerts': ?disabledAlerts,
      'emailAccountAdmins': ?emailAccountAdmins,
      'emailAddresses': ?emailAddresses,
      'retentionDays': ?retentionDays,
      'state': ?state,
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageEndpoint': ?storageEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabledAlerts: pulumi.decodeOptionalInput(
        map['disabledAlerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailAccountAdmins: pulumi.decodeOptionalInput(
        map['emailAccountAdmins'],
        pulumi.decodeString,
      ),
      emailAddresses: pulumi.decodeOptionalInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      storageAccountAccessKey: pulumi.decodeOptionalInput(
        map['storageAccountAccessKey'],
        pulumi.decodeString,
      ),
      storageEndpoint: pulumi.decodeOptionalInput(
        map['storageEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
