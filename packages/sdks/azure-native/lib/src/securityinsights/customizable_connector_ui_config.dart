// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connectivity_criterion.dart';
import 'connector_data_type.dart';
import 'connector_definitions_availability.dart';
import 'connector_definitions_permissions.dart';
import 'graph_query.dart';
import 'instruction_step.dart';

/// The UiConfig for 'Customizable' connector definition kind.
class const CustomizableConnectorUiConfig({
  /// The exposure status of the connector to the customers.
  final pulumi.Input<ConnectorDefinitionsAvailability?>? availability,

  /// Gets or sets the way the connector checks whether the connector is connected.
  required final pulumi.Input<List<ConnectivityCriterion>> connectivityCriteria,

  /// Gets or sets the data types to check for last data received.
  required final pulumi.Input<List<ConnectorDataType>> dataTypes,

  /// Gets or sets the connector description in markdown format.
  required final pulumi.Input<String> descriptionMarkdown,

  /// Gets or sets the graph queries to show the current data volume over time.
  required final pulumi.Input<List<GraphQuery>> graphQueries,

  /// Gets or sets custom connector id. optional field.
  final pulumi.Input<String?>? id,

  /// Gets or sets the instruction steps to enable the connector.
  required final pulumi.Input<List<InstructionStep>> instructionSteps,

  /// Gets or sets a value indicating whether to use 'OR'(SOME) or 'AND' between ConnectivityCriteria items.
  final pulumi.Input<bool?>? isConnectivityCriteriasMatchSome,

  /// Gets or sets the connector logo to be used when displaying the connector within Azure Sentinel's connector's gallery.
  /// The logo value should be in SVG format.
  final pulumi.Input<String?>? logo,

  /// The required Permissions for the connector.
  required final pulumi.Input<ConnectorDefinitionsPermissions> permissions,

  /// Gets or sets the connector publisher name.
  required final pulumi.Input<String> publisher,

  /// Gets or sets the connector blade title.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availability':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorDefinitionsAvailability,
            Map<String, dynamic>
          >(availability, (value) => value.toMap()),
      'connectivityCriteria':
          pulumi.Input.mapInputValue<
            List<ConnectivityCriterion>,
            List<Map<String, dynamic>>
          >(
            connectivityCriteria,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectivityCriterion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataTypes':
          pulumi.Input.mapInputValue<
            List<ConnectorDataType>,
            List<Map<String, dynamic>>
          >(
            dataTypes,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectorDataType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'descriptionMarkdown': descriptionMarkdown,
      'graphQueries':
          pulumi.Input.mapInputValue<
            List<GraphQuery>,
            List<Map<String, dynamic>>
          >(
            graphQueries,
            (value) =>
                pulumi.Input.encodeList<GraphQuery, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'id': ?id,
      'instructionSteps':
          pulumi.Input.mapInputValue<
            List<InstructionStep>,
            List<Map<String, dynamic>>
          >(
            instructionSteps,
            (value) =>
                pulumi.Input.encodeList<InstructionStep, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'isConnectivityCriteriasMatchSome': ?isConnectivityCriteriasMatchSome,
      'logo': ?logo,
      'permissions':
          pulumi.Input.mapInputValue<
            ConnectorDefinitionsPermissions,
            Map<String, dynamic>
          >(permissions, (value) => value.toMap()),
      'publisher': publisher,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availability: pulumi.decodeOptionalObjectInput(
        map['availability'],
        ConnectorDefinitionsAvailability.fromMap,
      ),
      connectivityCriteria: pulumi.decodeInput(
        map['connectivityCriteria'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectivityCriterion.fromMap),
      ),
      dataTypes: pulumi.decodeInput(
        map['dataTypes'],
        (value) => pulumi.decodeObjectList(value, ConnectorDataType.fromMap),
      ),
      descriptionMarkdown: pulumi.decodeInput(
        map['descriptionMarkdown'],
        pulumi.decodeString,
      ),
      graphQueries: pulumi.decodeInput(
        map['graphQueries'],
        (value) => pulumi.decodeObjectList(value, GraphQuery.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      instructionSteps: pulumi.decodeInput(
        map['instructionSteps'],
        (value) => pulumi.decodeObjectList(value, InstructionStep.fromMap),
      ),
      isConnectivityCriteriasMatchSome: pulumi.decodeOptionalInput(
        map['isConnectivityCriteriasMatchSome'],
        pulumi.decodeBool,
      ),
      logo: pulumi.decodeOptionalInput(map['logo'], pulumi.decodeString),
      permissions: pulumi.decodeObjectInput(
        map['permissions'],
        ConnectorDefinitionsPermissions.fromMap,
      ),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
