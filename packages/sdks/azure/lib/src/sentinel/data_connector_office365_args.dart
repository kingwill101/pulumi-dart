// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sentinel_data_connector_office365_data_connector_office365_args_doc}
/// The set of arguments for DataConnectorOffice365.
/// {@endtemplate}
/// {@macro pulumi_sentinel_data_connector_office365_data_connector_office365_args_doc}
class const DataConnectorOffice365Args({
  /// Should the Exchange data connector be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? exchangeEnabled,

  /// The ID of the Log Analytics Workspace that this Office 365 Data Connector resides in. Changing this forces a new Office 365 Data Connector to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The name which should be used for this Office 365 Data Connector. Changing this forces a new Office 365 Data Connector to be created.
  final pulumi.Input<String?>? name,

  /// Should the SharePoint data connector be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? sharepointEnabled,

  /// Should the Microsoft Teams data connector be enabled? Defaults to `true`.
  ///
  /// &gt; **Note:** At least one of `exchangeEnabled`, `sharedpointEnabled` and `teamsEnabled` has to be specified.
  final pulumi.Input<bool?>? teamsEnabled,

  /// The ID of the Tenant that this Office 365 Data Connector connects to. Changing this forces a new Office 365 Data Connector to be created.
  ///
  /// &gt; **Note:** Currently, only the same tenant as the running account is allowed. Cross-tenant scenario is not supported yet.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exchangeEnabled': ?exchangeEnabled,
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'name': ?name,
      'sharepointEnabled': ?sharepointEnabled,
      'teamsEnabled': ?teamsEnabled,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exchangeEnabled: pulumi.decodeOptionalInput(
        map['exchangeEnabled'],
        pulumi.decodeBool,
      ),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sharepointEnabled: pulumi.decodeOptionalInput(
        map['sharepointEnabled'],
        pulumi.decodeBool,
      ),
      teamsEnabled: pulumi.decodeOptionalInput(
        map['teamsEnabled'],
        pulumi.decodeBool,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
