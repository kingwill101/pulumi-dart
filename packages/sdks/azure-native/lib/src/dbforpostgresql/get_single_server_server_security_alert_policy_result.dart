// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSingleServerServerSecurityAlertPolicy.
class const GetSingleServerServerSecurityAlertPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies an array of alerts that are disabled. Allowed values are: Sql_Injection, Sql_Injection_Vulnerability, Access_Anomaly
  final List<String>? disabledAlerts,

  /// Specifies that the alert is sent to the account administrators.
  final bool? emailAccountAdmins,

  /// Specifies an array of e-mail addresses to which the alert is sent.
  final List<String>? emailAddresses,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Specifies the number of days to keep in the Threat Detection audit logs.
  final int? retentionDays,

  /// Specifies the state of the policy, whether it is enabled or disabled.
  final String? state,

  /// Specifies the identifier key of the Threat Detection audit storage account.
  final String? storageAccountAccessKey,

  /// Specifies the blob storage endpoint (e.g. https://MyAccount.blob.core.windows.net). This blob storage will hold all Threat Detection audit logs.
  final String? storageEndpoint,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'disabledAlerts': ?disabledAlerts,
      'emailAccountAdmins': ?emailAccountAdmins,
      'emailAddresses': ?emailAddresses,
      'id': ?id,
      'name': ?name,
      'retentionDays': ?retentionDays,
      'state': ?state,
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageEndpoint': ?storageEndpoint,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
