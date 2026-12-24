// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connectivity_criterion_response.dart';
import 'connector_data_type_response.dart';
import 'connector_definitions_availability_response.dart';
import 'connector_definitions_permissions_response.dart';
import 'graph_query_response.dart';
import 'instruction_step_response.dart';

/// The UiConfig for 'Customizable' connector definition kind.
class const CustomizableConnectorUiConfigResponse({
  /// The exposure status of the connector to the customers.
  final pulumi.Input<ConnectorDefinitionsAvailabilityResponse?>? availability,

  /// Gets or sets the way the connector checks whether the connector is connected.
  required final pulumi.Input<List<ConnectivityCriterionResponse>>
  connectivityCriteria,

  /// Gets or sets the data types to check for last data received.
  required final pulumi.Input<List<ConnectorDataTypeResponse>> dataTypes,

  /// Gets or sets the connector description in markdown format.
  required final pulumi.Input<String> descriptionMarkdown,

  /// Gets or sets the graph queries to show the current data volume over time.
  required final pulumi.Input<List<GraphQueryResponse>> graphQueries,

  /// Gets or sets custom connector id. optional field.
  final pulumi.Input<String?>? id,

  /// Gets or sets the instruction steps to enable the connector.
  required final pulumi.Input<List<InstructionStepResponse>> instructionSteps,

  /// Gets or sets a value indicating whether to use 'OR'(SOME) or 'AND' between ConnectivityCriteria items.
  final pulumi.Input<bool?>? isConnectivityCriteriasMatchSome,

  /// Gets or sets the connector logo to be used when displaying the connector within Azure Sentinel's connector's gallery.
  /// The logo value should be in SVG format.
  final pulumi.Input<String?>? logo,

  /// The required Permissions for the connector.
  required final pulumi.Input<ConnectorDefinitionsPermissionsResponse>
  permissions,

  /// Gets or sets the connector publisher name.
  required final pulumi.Input<String> publisher,

  /// Gets or sets the connector blade title.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availability':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorDefinitionsAvailabilityResponse,
            Map<String, dynamic>
          >(availability, (value) => value.toMap()),
      'connectivityCriteria':
          pulumi.Input.mapInputValue<
            List<ConnectivityCriterionResponse>,
            List<Map<String, dynamic>>
          >(
            connectivityCriteria,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectivityCriterionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dataTypes':
          pulumi.Input.mapInputValue<
            List<ConnectorDataTypeResponse>,
            List<Map<String, dynamic>>
          >(
            dataTypes,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectorDataTypeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'descriptionMarkdown': descriptionMarkdown,
      'graphQueries':
          pulumi.Input.mapInputValue<
            List<GraphQueryResponse>,
            List<Map<String, dynamic>>
          >(
            graphQueries,
            (value) =>
                pulumi.Input.encodeList<
                  GraphQueryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'instructionSteps':
          pulumi.Input.mapInputValue<
            List<InstructionStepResponse>,
            List<Map<String, dynamic>>
          >(
            instructionSteps,
            (value) =>
                pulumi.Input.encodeList<
                  InstructionStepResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isConnectivityCriteriasMatchSome': ?isConnectivityCriteriasMatchSome,
      'logo': ?logo,
      'permissions':
          pulumi.Input.mapInputValue<
            ConnectorDefinitionsPermissionsResponse,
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
        ConnectorDefinitionsAvailabilityResponse.fromMap,
      ),
      connectivityCriteria: pulumi.decodeInput(
        map['connectivityCriteria'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectivityCriterionResponse.fromMap,
        ),
      ),
      dataTypes: pulumi.decodeInput(
        map['dataTypes'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectorDataTypeResponse.fromMap),
      ),
      descriptionMarkdown: pulumi.decodeInput(
        map['descriptionMarkdown'],
        pulumi.decodeString,
      ),
      graphQueries: pulumi.decodeInput(
        map['graphQueries'],
        (value) => pulumi.decodeObjectList(value, GraphQueryResponse.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      instructionSteps: pulumi.decodeInput(
        map['instructionSteps'],
        (value) =>
            pulumi.decodeObjectList(value, InstructionStepResponse.fromMap),
      ),
      isConnectivityCriteriasMatchSome: pulumi.decodeOptionalInput(
        map['isConnectivityCriteriasMatchSome'],
        pulumi.decodeBool,
      ),
      logo: pulumi.decodeOptionalInput(map['logo'], pulumi.decodeString),
      permissions: pulumi.decodeObjectInput(
        map['permissions'],
        ConnectorDefinitionsPermissionsResponse.fromMap,
      ),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
