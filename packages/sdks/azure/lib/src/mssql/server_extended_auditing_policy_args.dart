// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mssql_server_extended_auditing_policy_server_extended_auditing_policy_args_doc}
/// The set of arguments for ServerExtendedAuditingPolicy.
/// {@endtemplate}
/// {@macro pulumi_mssql_server_extended_auditing_policy_server_extended_auditing_policy_args_doc}
class const ServerExtendedAuditingPolicyArgs({
  /// A list of Actions-Groups and Actions to audit.
  final pulumi.Input<List<String>?>? auditActionsAndGroups,

  /// Whether to enable the extended auditing policy. Possible values are `true` and `false`. Defaults to `true`.
  ///
  /// &gt; **Note:** If `enabled` is `true`, `storageEndpoint` or `logMonitoringEnabled` are required.
  final pulumi.Input<bool?>? enabled,

  /// Enable audit events to Azure Monitor? To enable server audit events to Azure Monitor, please enable its main database audit events to Azure Monitor. Defaults to `true`.
  final pulumi.Input<bool?>? logMonitoringEnabled,

  /// Specifies condition of where clause when creating an audit.
  final pulumi.Input<String?>? predicateExpression,

  /// The number of days to retain logs for in the storage account. Defaults to `0`.
  final pulumi.Input<int?>? retentionInDays,

  /// The ID of the SQL Server to set the extended auditing policy. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serverId,

  /// The access key to use for the auditing storage account.
  final pulumi.Input<String?>? storageAccountAccessKey,

  /// Is `storageAccountAccessKey` value the storage's secondary key?
  final pulumi.Input<bool?>? storageAccountAccessKeyIsSecondary,

  /// The ID of the Subscription containing the Storage Account.
  final pulumi.Input<String?>? storageAccountSubscriptionId,

  /// The blob storage endpoint (e.g. &lt;https://example.blob.core.windows.net&gt;). This blob storage will hold all extended auditing logs.
  final pulumi.Input<String?>? storageEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditActionsAndGroups': ?auditActionsAndGroups,
      'enabled': ?enabled,
      'logMonitoringEnabled': ?logMonitoringEnabled,
      'predicateExpression': ?predicateExpression,
      'retentionInDays': ?retentionInDays,
      'serverId': serverId,
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageAccountAccessKeyIsSecondary': ?storageAccountAccessKeyIsSecondary,
      'storageAccountSubscriptionId': ?storageAccountSubscriptionId,
      'storageEndpoint': ?storageEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditActionsAndGroups: pulumi.decodeOptionalInput(
        map['auditActionsAndGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      logMonitoringEnabled: pulumi.decodeOptionalInput(
        map['logMonitoringEnabled'],
        pulumi.decodeBool,
      ),
      predicateExpression: pulumi.decodeOptionalInput(
        map['predicateExpression'],
        pulumi.decodeString,
      ),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
      storageAccountAccessKey: pulumi.decodeOptionalInput(
        map['storageAccountAccessKey'],
        pulumi.decodeString,
      ),
      storageAccountAccessKeyIsSecondary: pulumi.decodeOptionalInput(
        map['storageAccountAccessKeyIsSecondary'],
        pulumi.decodeBool,
      ),
      storageAccountSubscriptionId: pulumi.decodeOptionalInput(
        map['storageAccountSubscriptionId'],
        pulumi.decodeString,
      ),
      storageEndpoint: pulumi.decodeOptionalInput(
        map['storageEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
