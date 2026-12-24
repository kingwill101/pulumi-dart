// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sentinel_data_connector_microsoft_cloud_app_security_data_connector_microsoft_cloud_app_security_args_doc}
/// The set of arguments for DataConnectorMicrosoftCloudAppSecurity.
/// {@endtemplate}
/// {@macro pulumi_sentinel_data_connector_microsoft_cloud_app_security_data_connector_microsoft_cloud_app_security_args_doc}
class const DataConnectorMicrosoftCloudAppSecurityArgs({
  /// Should the alerts be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? alertsEnabled,

  /// Should the Discovery Logs be enabled? Defaults to `true`.
  ///
  /// &gt; **Note:** One of either `alertsEnabled` or `discoveryLogsEnabled` has to be specified.
  final pulumi.Input<bool?>? discoveryLogsEnabled,

  /// The ID of the Log Analytics Workspace that this Microsoft Cloud App Security Data Connector resides in. Changing this forces a new Microsoft Cloud App Security Data Connector to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The name which should be used for this Microsoft Cloud App Security Data Connector. Changing this forces a new Microsoft Cloud App Security Data Connector to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Tenant that this Microsoft Cloud App Security Data Connector connects to.
  ///
  /// &gt; **Note:** Currently, only the same tenant as the running account is allowed. Cross-tenant scenario is not supported yet.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertsEnabled': ?alertsEnabled,
      'discoveryLogsEnabled': ?discoveryLogsEnabled,
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'name': ?name,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertsEnabled: pulumi.decodeOptionalInput(
        map['alertsEnabled'],
        pulumi.decodeBool,
      ),
      discoveryLogsEnabled: pulumi.decodeOptionalInput(
        map['discoveryLogsEnabled'],
        pulumi.decodeBool,
      ),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
