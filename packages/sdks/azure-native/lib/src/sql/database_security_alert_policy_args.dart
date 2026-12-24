// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_alerts_policy_state.dart';

/// {@template pulumi_sql_database_security_alert_policy_args_doc}
/// The set of arguments for DatabaseSecurityAlertPolicy.
/// {@endtemplate}
/// {@macro pulumi_sql_database_security_alert_policy_args_doc}
class const DatabaseSecurityAlertPolicyArgs({
  /// The name of the  database for which the security alert policy is defined.
  required final pulumi.Input<String> databaseName,

  /// Specifies an array of alerts that are disabled. Allowed values are: Sql_Injection, Sql_Injection_Vulnerability, Access_Anomaly, Data_Exfiltration, Unsafe_Action, Brute_Force
  final pulumi.Input<List<String>?>? disabledAlerts,

  /// Specifies that the alert is sent to the account administrators.
  final pulumi.Input<bool?>? emailAccountAdmins,

  /// Specifies an array of e-mail addresses to which the alert is sent.
  final pulumi.Input<List<String>?>? emailAddresses,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the number of days to keep in the Threat Detection audit logs.
  final pulumi.Input<int?>? retentionDays,

  /// The name of the security alert policy.
  final pulumi.Input<String?>? securityAlertPolicyName,

  /// The name of the  server.
  required final pulumi.Input<String> serverName,

  /// Specifies the state of the policy, whether it is enabled or disabled or a policy has not been applied yet on the specific database.
  required final pulumi.Input<SecurityAlertsPolicyState> state,

  /// Specifies the identifier key of the Threat Detection audit storage account.
  final pulumi.Input<String?>? storageAccountAccessKey,

  /// Specifies the blob storage endpoint (e.g. https://MyAccount.blob.core.windows.net). This blob storage will hold all Threat Detection audit logs.
  final pulumi.Input<String?>? storageEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'disabledAlerts': ?disabledAlerts,
      'emailAccountAdmins': ?emailAccountAdmins,
      'emailAddresses': ?emailAddresses,
      'resourceGroupName': resourceGroupName,
      'retentionDays': ?retentionDays,
      'securityAlertPolicyName': ?securityAlertPolicyName,
      'serverName': serverName,
      'state': pulumi.Input.mapInputValue<SecurityAlertsPolicyState, String>(
        state,
        (value) => value.wireValue,
      ),
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageEndpoint': ?storageEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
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
      securityAlertPolicyName: pulumi.decodeOptionalInput(
        map['securityAlertPolicyName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      state: pulumi.decodeEnumInput(
        map['state'],
        SecurityAlertsPolicyState.fromValue,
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
