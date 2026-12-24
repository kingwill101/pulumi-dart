// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_rule_data_flow.dart';
import 'data_collection_rule_data_sources.dart';
import 'data_collection_rule_destinations.dart';
import 'data_collection_rule_identity.dart';
import 'data_collection_rule_stream_declaration.dart';

/// Input properties used for looking up and filtering DataCollectionRule resources.
class const DataCollectionRuleState({
  /// The resource ID of the Data Collection Endpoint that this rule can be used with.
  final pulumi.Input<String?>? dataCollectionEndpointId,

  /// One or more `dataFlow` blocks as defined below.
  final pulumi.Input<List<DataCollectionRuleDataFlow>?>? dataFlows,

  /// A `dataSources` block as defined below. This property is optional and can be omitted if the rule is meant to be used via direct calls to the provisioned endpoint.
  final pulumi.Input<DataCollectionRuleDataSources?>? dataSources,

  /// The description of the Data Collection Rule.
  final pulumi.Input<String?>? description,

  /// A `destinations` block as defined below.
  final pulumi.Input<DataCollectionRuleDestinations?>? destinations,

  /// An `identity` block as defined below.
  final pulumi.Input<DataCollectionRuleIdentity?>? identity,

  /// The immutable ID of the Data Collection Rule.
  final pulumi.Input<String?>? immutableId,

  /// The kind of the Data Collection Rule. Possible values are `Linux`, `Windows`, `AgentDirectToStore` and `WorkspaceTransforms`. A rule of kind `Linux` does not allow for `windowsEventLog` data sources. And a rule of kind `Windows` does not allow for `syslog` data sources. If kind is not specified, all kinds of data sources are allowed.
  ///
  /// &gt; **Note:** Once `kind` has been set, changing it forces a new Data Collection Rule to be created.
  final pulumi.Input<String?>? kind,

  /// The Azure Region where the Data Collection Rule should exist. Changing this forces a new Data Collection Rule to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Data Collection Rule. Changing this forces a new Data Collection Rule to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Data Collection Rule should exist. Changing this forces a new Data Collection Rule to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `streamDeclaration` block as defined below.
  final pulumi.Input<List<DataCollectionRuleStreamDeclaration>?>?
  streamDeclarations,

  /// A mapping of tags which should be assigned to the Data Collection Rule.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectionEndpointId': ?dataCollectionEndpointId,
      'dataFlows':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleDataFlow>,
            List<Map<String, dynamic>>
          >(
            dataFlows,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleDataFlow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataSources':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollectionRuleDataSources,
            Map<String, dynamic>
          >(dataSources, (value) => value.toMap()),
      'description': ?description,
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollectionRuleDestinations,
            Map<String, dynamic>
          >(destinations, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            DataCollectionRuleIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'immutableId': ?immutableId,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'streamDeclarations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataCollectionRuleStreamDeclaration>,
            List<Map<String, dynamic>>
          >(
            streamDeclarations,
            (value) =>
                pulumi.Input.encodeList<
                  DataCollectionRuleStreamDeclaration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCollectionEndpointId: pulumi.decodeOptionalInput(
        map['dataCollectionEndpointId'],
        pulumi.decodeString,
      ),
      dataFlows: pulumi.decodeOptionalInput(
        map['dataFlows'],
        (value) =>
            pulumi.decodeObjectList(value, DataCollectionRuleDataFlow.fromMap),
      ),
      dataSources: pulumi.decodeOptionalObjectInput(
        map['dataSources'],
        DataCollectionRuleDataSources.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeOptionalObjectInput(
        map['destinations'],
        DataCollectionRuleDestinations.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        DataCollectionRuleIdentity.fromMap,
      ),
      immutableId: pulumi.decodeOptionalInput(
        map['immutableId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      streamDeclarations: pulumi.decodeOptionalInput(
        map['streamDeclarations'],
        (value) => pulumi.decodeObjectList(
          value,
          DataCollectionRuleStreamDeclaration.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
