// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sentinel_data_connector_threat_intelligence_taxii_data_connector_threat_intelligence_taxii_args_doc}
/// The set of arguments for DataConnectorThreatIntelligenceTaxii.
/// {@endtemplate}
/// {@macro pulumi_sentinel_data_connector_threat_intelligence_taxii_data_connector_threat_intelligence_taxii_args_doc}
class const DataConnectorThreatIntelligenceTaxiiArgs({
  /// The API root URI of the TAXII server.
  required final pulumi.Input<String> apiRootUrl,

  /// The collection ID of the TAXII server.
  required final pulumi.Input<String> collectionId,

  /// The friendly name which should be used for this Threat Intelligence TAXII Data Connector.
  required final pulumi.Input<String> displayName,

  /// The ID of the Log Analytics Workspace that this Threat Intelligence TAXII Data Connector resides in. Changing this forces a new Threat Intelligence TAXII Data Connector to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The lookback date for the TAXII server in RFC3339. Defaults to `1970-01-01T00:00:00Z`.
  final pulumi.Input<String?>? lookbackDate,

  /// The name which should be used for this Threat Intelligence TAXII Data Connector. Changing this forces a new Threat Intelligence TAXII Data Connector to be created.
  final pulumi.Input<String?>? name,

  /// The password for the TAXII server.
  final pulumi.Input<String?>? password,

  /// The polling frequency for the TAXII server. Possible values are `OnceAMinute`, `OnceAnHour` and `OnceADay`. Defaults to `OnceAnHour`.
  final pulumi.Input<String?>? pollingFrequency,

  /// The ID of the tenant that this Threat Intelligence TAXII Data Connector connects to. Changing this forces a new Threat Intelligence TAXII Data Connector to be created.
  ///
  /// &gt; **Note:** Currently, only the same tenant as the running account is allowed. Cross-tenant scenario is not supported yet.
  final pulumi.Input<String?>? tenantId,

  /// The user name for the TAXII server.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiRootUrl': apiRootUrl,
      'collectionId': collectionId,
      'displayName': displayName,
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'lookbackDate': ?lookbackDate,
      'name': ?name,
      'password': ?password,
      'pollingFrequency': ?pollingFrequency,
      'tenantId': ?tenantId,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiRootUrl: pulumi.decodeInput(map['apiRootUrl'], pulumi.decodeString),
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      lookbackDate: pulumi.decodeOptionalInput(
        map['lookbackDate'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      pollingFrequency: pulumi.decodeOptionalInput(
        map['pollingFrequency'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
