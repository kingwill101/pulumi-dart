// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerThreatDetectionPolicy({
  /// Specifies a list of alerts which should be disabled. Possible values are `Sql_Injection`, `Sql_Injection_Vulnerability`, `Access_Anomaly`, `Data_Exfiltration` and `Unsafe_Action`.
  final pulumi.Input<List<String>?>? disabledAlerts,

  /// Should the account administrators be emailed when this alert is triggered?
  final pulumi.Input<bool?>? emailAccountAdmins,

  /// A list of email addresses which alerts should be sent to.
  final pulumi.Input<List<String>?>? emailAddresses,

  /// Is the policy enabled?
  final pulumi.Input<bool?>? enabled,

  /// Specifies the number of days to keep in the Threat Detection audit logs.
  final pulumi.Input<int?>? retentionDays,

  /// Specifies the identifier key of the Threat Detection audit storage account.
  final pulumi.Input<String?>? storageAccountAccessKey,

  /// Specifies the blob storage endpoint (e.g. &lt;https://example.blob.core.windows.net&gt;). This blob storage will hold all Threat Detection audit logs.
  final pulumi.Input<String?>? storageEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledAlerts': ?disabledAlerts,
      'emailAccountAdmins': ?emailAccountAdmins,
      'emailAddresses': ?emailAddresses,
      'enabled': ?enabled,
      'retentionDays': ?retentionDays,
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
        pulumi.decodeBool,
      ),
      emailAddresses: pulumi.decodeOptionalInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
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
