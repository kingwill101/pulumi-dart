// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_workspace_security_alert_policy_workspace_security_alert_policy_args_doc}
/// The set of arguments for WorkspaceSecurityAlertPolicy.
/// {@endtemplate}
/// {@macro pulumi_synapse_workspace_security_alert_policy_workspace_security_alert_policy_args_doc}
class const WorkspaceSecurityAlertPolicyArgs({
  /// Specifies an array of alerts that are disabled. Allowed values are: `Sql_Injection`, `Sql_Injection_Vulnerability`, `Access_Anomaly`, `Data_Exfiltration`, `Unsafe_Action`.
  final pulumi.Input<List<String>?>? disabledAlerts,

  /// Boolean flag which specifies if the alert is sent to the account administrators or not. Defaults to `false`.
  final pulumi.Input<bool?>? emailAccountAdminsEnabled,

  /// Specifies an array of email addresses to which the alert is sent.
  final pulumi.Input<List<String>?>? emailAddresses,

  /// Specifies the state of the policy, whether it is enabled or disabled or a policy has not been applied yet on the specific workspace. Possible values are `Disabled`, `Enabled` and `New`.
  required final pulumi.Input<String> policyState,

  /// Specifies the number of days to keep in the Threat Detection audit logs. Defaults to `0`.
  final pulumi.Input<int?>? retentionDays,

  /// Specifies the identifier key of the Threat Detection audit storage account.
  final pulumi.Input<String?>? storageAccountAccessKey,

  /// Specifies the blob storage endpoint (e.g. &lt;https://example.blob.core.windows.net&gt;). This blob storage will hold all Threat Detection audit logs.
  final pulumi.Input<String?>? storageEndpoint,

  /// Specifies the ID of the Synapse Workspace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> synapseWorkspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledAlerts': ?disabledAlerts,
      'emailAccountAdminsEnabled': ?emailAccountAdminsEnabled,
      'emailAddresses': ?emailAddresses,
      'policyState': policyState,
      'retentionDays': ?retentionDays,
      'storageAccountAccessKey': ?storageAccountAccessKey,
      'storageEndpoint': ?storageEndpoint,
      'synapseWorkspaceId': synapseWorkspaceId,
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
      policyState: pulumi.decodeInput(map['policyState'], pulumi.decodeString),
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
      synapseWorkspaceId: pulumi.decodeInput(
        map['synapseWorkspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
