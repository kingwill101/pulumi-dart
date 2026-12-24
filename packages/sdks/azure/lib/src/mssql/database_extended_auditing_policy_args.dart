// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mssql_database_extended_auditing_policy_database_extended_auditing_policy_args_doc}
/// The set of arguments for DatabaseExtendedAuditingPolicy.
/// {@endtemplate}
/// {@macro pulumi_mssql_database_extended_auditing_policy_database_extended_auditing_policy_args_doc}
class const DatabaseExtendedAuditingPolicyArgs({
  /// The ID of the SQL database to set the extended auditing policy. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// Whether to enable the extended auditing policy. Possible values are `true` and `false`. Defaults to `true`.
  ///
  /// &gt; **Note:** If `enabled` is `true`, `storageEndpoint` or `logMonitoringEnabled` are required.
  final pulumi.Input<bool?>? enabled,

  /// Enable audit events to Azure Monitor? Defaults to `true`.
  ///
  /// &gt; **Note:** To enable sending audit events to Log Analytics, please refer to the example which can be found in the `./examples/sql-azure/sql_auditing_log_analytics` directory within the GitHub Repository.  To enable sending server audit events to Log Analytics, please enable the master database to send audit events to Log Analytics.
  /// To enable audit events to Eventhub, please refer to the example which can be found in the `./examples/sql-azure/sql_auditing_eventhub` directory within the GitHub Repository.
  final pulumi.Input<bool?>? logMonitoringEnabled,

  /// The number of days to retain logs for in the storage account. Defaults to `0`.
  final pulumi.Input<int?>? retentionInDays,

  /// The access key to use for the auditing storage account.
  final pulumi.Input<String?>? storageAccountAccessKey,

  /// Is `storageAccountAccessKey` value the storage's secondary key?
  final pulumi.Input<bool?>? storageAccountAccessKeyIsSecondary,

  /// The blob storage endpoint (e.g. &lt;https://example.blob.core.windows.net&gt;). This blob storage will hold all extended auditing logs.
  final pulumi.Input<String?>? storageEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseId': databaseId,
      'enabled': ?enabled,
      'logMonitoringEnabled': ?logMonitoringEnabled,
      'retentionInDays': ?retentionInDays,
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageAccountAccessKeyIsSecondary': ?storageAccountAccessKeyIsSecondary,
      'storageEndpoint': ?storageEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      logMonitoringEnabled: pulumi.decodeOptionalInput(
        map['logMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      storageAccountAccessKey: pulumi.decodeOptionalInput(
        map['storageAccountAccessKey'],
        pulumi.decodeString,
      ),
      storageAccountAccessKeyIsSecondary: pulumi.decodeOptionalInput(
        map['storageAccountAccessKeyIsSecondary'],
        pulumi.decodeBool,
      ),
      storageEndpoint: pulumi.decodeOptionalInput(
        map['storageEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
