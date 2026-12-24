// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDatabaseThreatDetectionPolicy.
class const GetDatabaseThreatDetectionPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies the semicolon-separated list of alerts that are disabled, or empty string to disable no alerts. Possible values: Sql_Injection; Sql_Injection_Vulnerability; Access_Anomaly; Data_Exfiltration; Unsafe_Action.
  final String? disabledAlerts,

  /// Specifies that the alert is sent to the account administrators.
  final String? emailAccountAdmins,

  /// Specifies the semicolon-separated list of e-mail addresses to which the alert is sent.
  final String? emailAddresses,

  /// Resource ID.
  final String? id,

  /// Resource kind.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// Resource name.
  final String? name,

  /// Specifies the number of days to keep in the Threat Detection audit logs.
  final int? retentionDays,

  /// Specifies the state of the policy. If state is Enabled, storageEndpoint and storageAccountAccessKey are required.
  final String? state,

  /// Specifies the blob storage endpoint (e.g. https://MyAccount.blob.core.windows.net). This blob storage will hold all Threat Detection audit logs. If state is Enabled, storageEndpoint is required.
  final String? storageEndpoint,

  /// Resource type.
  final String? type,

  /// Specifies whether to use the default server policy.
  final String? useServerDefault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'disabledAlerts': ?disabledAlerts,
      'emailAccountAdmins': ?emailAccountAdmins,
      'emailAddresses': ?emailAddresses,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'retentionDays': ?retentionDays,
      'state': ?state,
      'storageEndpoint': ?storageEndpoint,
      'type': ?type,
      'useServerDefault': ?useServerDefault,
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
        pulumi.decodeString,
      ),
      emailAccountAdmins: pulumi.decodeOptional(
        map['emailAccountAdmins'],
        pulumi.decodeString,
      ),
      emailAddresses: pulumi.decodeOptional(
        map['emailAddresses'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      retentionDays: pulumi.decodeOptional(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      storageEndpoint: pulumi.decodeOptional(
        map['storageEndpoint'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      useServerDefault: pulumi.decodeOptional(
        map['useServerDefault'],
        pulumi.decodeString,
      ),
    );
  }
}
