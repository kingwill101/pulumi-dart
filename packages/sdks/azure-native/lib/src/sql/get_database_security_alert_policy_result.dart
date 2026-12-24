// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getDatabaseSecurityAlertPolicy.
class const GetDatabaseSecurityAlertPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies the UTC creation time of the policy.
  final String? creationTime,

  /// Specifies an array of alerts that are disabled. Allowed values are: Sql_Injection, Sql_Injection_Vulnerability, Access_Anomaly, Data_Exfiltration, Unsafe_Action, Brute_Force
  final List<String>? disabledAlerts,

  /// Specifies that the alert is sent to the account administrators.
  final bool? emailAccountAdmins,

  /// Specifies an array of e-mail addresses to which the alert is sent.
  final List<String>? emailAddresses,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// Specifies the number of days to keep in the Threat Detection audit logs.
  final int? retentionDays,

  /// Specifies the state of the policy, whether it is enabled or disabled or a policy has not been applied yet on the specific database.
  final String? state,

  /// Specifies the identifier key of the Threat Detection audit storage account.
  final String? storageAccountAccessKey,

  /// Specifies the blob storage endpoint (e.g. https://MyAccount.blob.core.windows.net). This blob storage will hold all Threat Detection audit logs.
  final String? storageEndpoint,

  /// SystemData of SecurityAlertPolicyResource.
  final SystemDataResponse? systemData,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationTime': ?creationTime,
      'disabledAlerts': ?disabledAlerts,
      'emailAccountAdmins': ?emailAccountAdmins,
      'emailAddresses': ?emailAddresses,
      'id': ?id,
      'name': ?name,
      'retentionDays': ?retentionDays,
      'state': ?state,
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageEndpoint': ?storageEndpoint,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      disabledAlerts: pulumi.decodeOptional(
        map['disabledAlerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      emailAccountAdmins: pulumi.decodeOptional(
        map['emailAccountAdmins'],
        pulumi.decodeBool,
      ),
      emailAddresses: pulumi.decodeOptional(
        map['emailAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      retentionDays: pulumi.decodeOptional(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      storageAccountAccessKey: pulumi.decodeOptional(
        map['storageAccountAccessKey'],
        pulumi.decodeString,
      ),
      storageEndpoint: pulumi.decodeOptional(
        map['storageEndpoint'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
