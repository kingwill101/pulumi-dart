// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mssql_server_security_alert_policy_server_security_alert_policy_args_doc}
/// The set of arguments for ServerSecurityAlertPolicy.
/// {@endtemplate}
/// {@macro pulumi_mssql_server_security_alert_policy_server_security_alert_policy_args_doc}
class const ServerSecurityAlertPolicyArgs({
  /// Specifies an array of alerts that are disabled. Allowed values are: `Sql_Injection`, `Sql_Injection_Vulnerability`, `Access_Anomaly`, `Data_Exfiltration`, `Unsafe_Action`.
  final pulumi.Input<List<String>?>? disabledAlerts,

  /// Are the alerts sent to the account administrators? Possible values are `true` or `false`. Defaults to `false`.
  final pulumi.Input<bool?>? emailAccountAdmins,

  /// Specifies an array of email addresses to which the alert is sent.
  final pulumi.Input<List<String>?>? emailAddresses,

  /// The name of the resource group that contains the MS SQL Server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the number of days to keep the Threat Detection audit logs. Defaults to `0`.
  final pulumi.Input<int?>? retentionDays,

  /// Specifies the name of the MS SQL Server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serverName,

  /// Specifies the state of the policy. Possible values are `Disabled` or `Enabled`.
  required final pulumi.Input<String> state,

  /// Specifies the primary access key of the Threat Detection audit logs blob storage endpoint.
  ///
  /// &gt; **Note:** The `storageAccountAccessKey` only applies if the storage account is not behind a virtual network or a firewall.
  final pulumi.Input<String?>? storageAccountAccessKey,

  /// Specifies the blob storage endpoint that will hold all Threat Detection audit logs (e.g., `https://example.blob.core.windows.net`).
  ///
  /// &gt; **Note:** The `storageAccountAccessKey` field is required when the `storageEndpoint` field has been set.
  ///
  /// &gt; **Note:** Storage accounts configured with `sharedAccessKeyEnabled = false` cannot be used for the `storageEndpoint` field.
  final pulumi.Input<String?>? storageEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledAlerts': ?disabledAlerts,
      'emailAccountAdmins': ?emailAccountAdmins,
      'emailAddresses': ?emailAddresses,
      'resourceGroupName': resourceGroupName,
      'retentionDays': ?retentionDays,
      'serverName': serverName,
      'state': state,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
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
