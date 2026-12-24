// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_rule_resource_response_identity.dart';
import 'data_collection_rule_resource_response_system_data.dart';
import 'data_collection_rule_response_data_sources.dart';
import 'data_collection_rule_response_destinations.dart';
import 'data_collection_rule_response_metadata.dart';
import 'data_flow_response.dart';
import 'stream_declaration_response.dart';

/// Result data returned by getDataCollectionRule.
class const GetDataCollectionRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource ID of the data collection endpoint that this rule can be used with.
  final String? dataCollectionEndpointId,

  /// The specification of data flows.
  final List<DataFlowResponse>? dataFlows,

  /// The specification of data sources.
  /// This property is optional and can be omitted if the rule is meant to be used via direct calls to the provisioned endpoint.
  final DataCollectionRuleResponseDataSources? dataSources,

  /// Description of the data collection rule.
  final String? description,

  /// The specification of destinations.
  final DataCollectionRuleResponseDestinations? destinations,

  /// Resource entity tag (ETag).
  final String? etag,

  /// Fully qualified ID of the resource.
  final String? id,

  /// Managed service identity of the resource.
  final DataCollectionRuleResourceResponseIdentity? identity,

  /// The immutable ID of this data collection rule. This property is READ-ONLY.
  final String? immutableId,

  /// The kind of the resource.
  final String? kind,

  /// The geo-location where the resource lives.
  final String? location,

  /// Metadata about the resource
  final DataCollectionRuleResponseMetadata? metadata,

  /// The name of the resource.
  final String? name,

  /// The resource provisioning state.
  final String? provisioningState,

  /// Declaration of custom streams used in this rule.
  final Map<String, StreamDeclarationResponse>? streamDeclarations,

  /// Metadata pertaining to creation and last modification of the resource.
  final DataCollectionRuleResourceResponseSystemData? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataCollectionEndpointId': ?dataCollectionEndpointId,
      'dataFlows': ?switch (dataFlows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<DataFlowResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dataSources': ?dataSources?.toMap(),
      'description': ?description,
      'destinations': ?destinations?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'immutableId': ?immutableId,
      'kind': ?kind,
      'location': ?location,
      'metadata': ?metadata?.toMap(),
      'name': ?name,
      'provisioningState': ?provisioningState,
      'streamDeclarations': ?switch (streamDeclarations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            StreamDeclarationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataCollectionEndpointId: pulumi.decodeOptional(
        map['dataCollectionEndpointId'],
        pulumi.decodeString,
      ),
      dataFlows: pulumi.decodeOptional(
        map['dataFlows'],
        (value) => pulumi.decodeObjectList(value, DataFlowResponse.fromMap),
      ),
      dataSources: pulumi.decodeNullableObject(
        map['dataSources'],
        DataCollectionRuleResponseDataSources.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeNullableObject(
        map['destinations'],
        DataCollectionRuleResponseDestinations.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        DataCollectionRuleResourceResponseIdentity.fromMap,
      ),
      immutableId: pulumi.decodeOptional(
        map['immutableId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        DataCollectionRuleResponseMetadata.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      streamDeclarations: pulumi.decodeOptional(
        map['streamDeclarations'],
        (value) =>
            pulumi.decodeObjectMap(value, StreamDeclarationResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        DataCollectionRuleResourceResponseSystemData.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
