// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_collection_rule_data_flow.dart';
import 'get_data_collection_rule_data_source.dart';
import 'get_data_collection_rule_destination.dart';
import 'get_data_collection_rule_identity.dart';
import 'get_data_collection_rule_stream_declaration.dart';

/// Result data returned by getDataCollectionRule.
class const GetDataCollectionRuleResult({
  /// The resource ID of the Data Collection Endpoint that this rule can be used with.
  final String? dataCollectionEndpointId,

  /// One or more `dataFlow` blocks as defined below.
  final List<GetDataCollectionRuleDataFlow>? dataFlows,

  /// A `dataSources` block as defined below. This property is optional and can be omitted if the rule is meant to be used via direct calls to the provisioned endpoint.
  final List<GetDataCollectionRuleDataSource>? dataSources,

  /// The description of the Data Collection Rule.
  final String? description,

  /// Specifies a list of destination names. A `azureMonitorMetrics` data source only allows for stream of kind `Microsoft-InsightsMetrics`.
  final List<GetDataCollectionRuleDestination>? destinations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetDataCollectionRuleIdentity>? identities,
  final String? immutableId,

  /// The kind of the Data Collection Rule. Possible values are `Linux`, `Windows`,and `AgentDirectToStore`. A rule of kind `Linux` does not allow for `windowsEventLog` data sources. And a rule of kind `Windows` does not allow for `syslog` data sources. If kind is not specified, all kinds of data sources are allowed.
  final String? kind,

  /// The Azure Region where the Data Collection Rule should exist. Changing this forces a new Data Collection Rule to be created.
  final String? location,

  /// The name which should be used for this data source. This name should be unique across all data sources regardless of type within the Data Collection Rule.
  final String? name,
  final String? resourceGroupName,

  /// A `streamDeclaration` block as defined below.
  final List<GetDataCollectionRuleStreamDeclaration>? streamDeclarations,

  /// A mapping of tags which should be assigned to the Data Collection Rule.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectionEndpointId': ?dataCollectionEndpointId,
      'dataFlows': ?switch (dataFlows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataCollectionRuleDataFlow,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataSources': ?switch (dataSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataCollectionRuleDataSource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'destinations': ?switch (destinations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataCollectionRuleDestination,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataCollectionRuleIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'immutableId': ?immutableId,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'streamDeclarations': ?switch (streamDeclarations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDataCollectionRuleStreamDeclaration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCollectionEndpointId: pulumi.decodeOptional(
        map['dataCollectionEndpointId'],
        pulumi.decodeString,
      ),
      dataFlows: pulumi.decodeOptional(
        map['dataFlows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataFlow.fromMap,
        ),
      ),
      dataSources: pulumi.decodeOptional(
        map['dataSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDataSource.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeOptional(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleDestination.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleIdentity.fromMap,
        ),
      ),
      immutableId: pulumi.decodeOptional(
        map['immutableId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      streamDeclarations: pulumi.decodeOptional(
        map['streamDeclarations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataCollectionRuleStreamDeclaration.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
