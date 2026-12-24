// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_database_threat_detection_policy_args_doc}
/// The set of arguments for DatabaseThreatDetectionPolicy.
/// {@endtemplate}
/// {@macro pulumi_sql_database_threat_detection_policy_args_doc}
class const DatabaseThreatDetectionPolicyArgs({
  /// The name of the database for which database Threat Detection policy is defined.
  required final pulumi.Input<String> databaseName,

  /// Specifies the semicolon-separated list of alerts that are disabled, or empty string to disable no alerts. Possible values: Sql_Injection; Sql_Injection_Vulnerability; Access_Anomaly; Data_Exfiltration; Unsafe_Action.
  final pulumi.Input<String?>? disabledAlerts,

  /// Specifies that the alert is sent to the account administrators.
  final pulumi.Input<dynamic>? emailAccountAdmins,

  /// Specifies the semicolon-separated list of e-mail addresses to which the alert is sent.
  final pulumi.Input<String?>? emailAddresses,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the number of days to keep in the Threat Detection audit logs.
  final pulumi.Input<int?>? retentionDays,

  /// The name of the security alert policy.
  final pulumi.Input<String?>? securityAlertPolicyName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// Specifies the state of the policy. If state is Enabled, storageEndpoint and storageAccountAccessKey are required.
  required final pulumi.Input<dynamic> state,

  /// Specifies the identifier key of the Threat Detection audit storage account. If state is Enabled, storageAccountAccessKey is required.
  final pulumi.Input<String?>? storageAccountAccessKey,

  /// Specifies the blob storage endpoint (e.g. https://MyAccount.blob.core.windows.net). This blob storage will hold all Threat Detection audit logs. If state is Enabled, storageEndpoint is required.
  final pulumi.Input<String?>? storageEndpoint,

  /// Specifies whether to use the default server policy.
  final pulumi.Input<dynamic>? useServerDefault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'disabledAlerts': ?disabledAlerts,
      'emailAccountAdmins': ?emailAccountAdmins,
      'emailAddresses': ?emailAddresses,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'retentionDays': ?retentionDays,
      'securityAlertPolicyName': ?securityAlertPolicyName,
      'serverName': serverName,
      'state': state,
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageEndpoint': ?storageEndpoint,
      'useServerDefault': ?useServerDefault,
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
        pulumi.decodeString,
      ),
      emailAccountAdmins: pulumi.decodeOptionalInput(
        map['emailAccountAdmins'],
        (value) => value,
      ),
      emailAddresses: pulumi.decodeOptionalInput(
        map['emailAddresses'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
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
      securityAlertPolicyName: pulumi.decodeOptionalInput(
        map['securityAlertPolicyName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], (value) => value),
      storageAccountAccessKey: pulumi.decodeOptionalInput(
        map['storageAccountAccessKey'],
        pulumi.decodeString,
      ),
      storageEndpoint: pulumi.decodeOptionalInput(
        map['storageEndpoint'],
        pulumi.decodeString,
      ),
      useServerDefault: pulumi.decodeOptionalInput(
        map['useServerDefault'],
        (value) => value,
      ),
    );
  }
}
