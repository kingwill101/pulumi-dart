// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_get_single_server_server_security_alert_policy_args_doc}
/// Arguments for getSingleServerServerSecurityAlertPolicy.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_get_single_server_server_security_alert_policy_args_doc}
class const GetSingleServerServerSecurityAlertPolicyArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the security alert policy.
  required final pulumi.Input<String> securityAlertPolicyName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'securityAlertPolicyName': securityAlertPolicyName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityAlertPolicyName: pulumi.decodeInput(
        map['securityAlertPolicyName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
