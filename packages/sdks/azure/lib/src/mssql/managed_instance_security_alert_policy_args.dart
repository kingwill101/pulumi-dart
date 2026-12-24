// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mssql_managed_instance_security_alert_policy_managed_instance_security_alert_policy_args_doc}
/// The set of arguments for ManagedInstanceSecurityAlertPolicy.
/// {@endtemplate}
/// {@macro pulumi_mssql_managed_instance_security_alert_policy_managed_instance_security_alert_policy_args_doc}
class const ManagedInstanceSecurityAlertPolicyArgs({
  /// Specifies an array of alerts that are disabled. Possible values are `Sql_Injection`, `Sql_Injection_Vulnerability`, `Access_Anomaly`, `Data_Exfiltration`, `Unsafe_Action` and `Brute_Force`.
  final pulumi.Input<List<String>?>? disabledAlerts,

  /// Boolean flag which specifies if the alert is sent to the account administrators or not. Defaults to `false`.
  final pulumi.Input<bool?>? emailAccountAdminsEnabled,

  /// Specifies an array of email addresses to which the alert is sent.
  final pulumi.Input<List<String>?>? emailAddresses,

  /// Specifies the state of the Security Alert Policy, whether it is enabled or disabled. Possible values are `true`, `false`.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the name of the MS SQL Managed Instance. Changing this forces a new resource to be created.
  required final pulumi.Input<String> managedInstanceName,

  /// The name of the resource group that contains the MS SQL Managed Instance. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the number of days to keep in the Threat Detection audit logs. Defaults to `0`.
  final pulumi.Input<int?>? retentionDays,

  /// Specifies the identifier key of the Threat Detection audit storage account. This is mandatory when you use `storageEndpoint` to specify a storage account blob endpoint.
  ///
  /// &gt; **Note:** Please note that storage accounts configured with `sharedAccessKeyEnabled = false` cannot be used to configure `azure.mssql.ManagedInstanceSecurityAlertPolicy` with `storageEndpoint` for now.
  final pulumi.Input<String?>? storageAccountAccessKey,

  /// Specifies the blob storage endpoint (e.g. https://example.blob.core.windows.net). This blob storage will hold all Threat Detection audit logs.
  final pulumi.Input<String?>? storageEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledAlerts': ?disabledAlerts,
      'emailAccountAdminsEnabled': ?emailAccountAdminsEnabled,
      'emailAddresses': ?emailAddresses,
      'enabled': ?enabled,
      'managedInstanceName': managedInstanceName,
      'resourceGroupName': resourceGroupName,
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
      emailAccountAdminsEnabled: pulumi.decodeOptionalInput(
        map['emailAccountAdminsEnabled'],
        pulumi.decodeBool,
      ),
      emailAddresses: pulumi.decodeOptionalInput(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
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
