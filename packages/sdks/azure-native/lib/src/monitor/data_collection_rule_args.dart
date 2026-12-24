// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_collection_rule_data_sources.dart';
import 'data_collection_rule_destinations.dart';
import 'data_collection_rule_resource_identity.dart';
import 'data_flow.dart';
import 'stream_declaration.dart';

/// {@template pulumi_monitor_data_collection_rule_args_doc}
/// The set of arguments for DataCollectionRule.
/// {@endtemplate}
/// {@macro pulumi_monitor_data_collection_rule_args_doc}
class const DataCollectionRuleArgs({
  /// The resource ID of the data collection endpoint that this rule can be used with.
  final pulumi.Input<String?>? dataCollectionEndpointId,

  /// The name of the data collection rule. The name is case insensitive.
  final pulumi.Input<String?>? dataCollectionRuleName,

  /// The specification of data flows.
  final pulumi.Input<List<DataFlow>?>? dataFlows,

  /// The specification of data sources.
  /// This property is optional and can be omitted if the rule is meant to be used via direct calls to the provisioned endpoint.
  final pulumi.Input<DataCollectionRuleDataSources?>? dataSources,

  /// Description of the data collection rule.
  final pulumi.Input<String?>? description,

  /// The specification of destinations.
  final pulumi.Input<DataCollectionRuleDestinations?>? destinations,

  /// Managed service identity of the resource.
  final pulumi.Input<DataCollectionRuleResourceIdentity?>? identity,

  /// The kind of the resource.
  final pulumi.Input<dynamic>? kind,

  /// The geo-location where the resource lives.
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Declaration of custom streams used in this rule.
  final pulumi.Input<Map<String, StreamDeclaration>?>? streamDeclarations,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectionEndpointId': ?dataCollectionEndpointId,
      'dataCollectionRuleName': ?dataCollectionRuleName,
      'dataFlows':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataFlow>,
            List<Map<String, dynamic>>
          >(
            dataFlows,
            (value) => pulumi.Input.encodeList<DataFlow, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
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
            DataCollectionRuleResourceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'streamDeclarations':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, StreamDeclaration>,
            Map<String, Map<String, dynamic>>
          >(
            streamDeclarations,
            (value) =>
                pulumi.Input.encodeMapValues<
                  StreamDeclaration,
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
      dataCollectionRuleName: pulumi.decodeOptionalInput(
        map['dataCollectionRuleName'],
        pulumi.decodeString,
      ),
      dataFlows: pulumi.decodeOptionalInput(
        map['dataFlows'],
        (value) => pulumi.decodeObjectList(value, DataFlow.fromMap),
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
        DataCollectionRuleResourceIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      streamDeclarations: pulumi.decodeOptionalInput(
        map['streamDeclarations'],
        (value) => pulumi.decodeObjectMap(value, StreamDeclaration.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
