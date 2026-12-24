// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_response.dart';

/// Properties of connection
class const ConnectionPropertiesResponse({
  /// Approver of this connection request
  required final pulumi.Input<String> approver,

  /// The timestamp that this connection request was submitted at
  required final pulumi.Input<String> dateSubmitted,

  /// Direction of data movement
  final pulumi.Input<String?>? direction,

  /// The flow types being requested for this connection
  final pulumi.Input<List<String>?>? flowTypes,

  /// Justification for the connection request
  final pulumi.Input<String?>? justification,

  /// Link status of the current connection
  required final pulumi.Input<String> linkStatus,

  /// Resource ID of the linked connection
  required final pulumi.Input<String> linkedConnectionId,

  /// PIN to link requests together
  final pulumi.Input<String?>? pin,

  /// Pipeline to use to transfer data
  required final pulumi.Input<String> pipeline,

  /// The policies for this connection
  final pulumi.Input<List<String>?>? policies,

  /// The primary contact for this connection request
  final pulumi.Input<String?>? primaryContact,

  /// Provisioning state of the connection
  required final pulumi.Input<String> provisioningState,

  /// Subscription ID to link cloud subscriptions together
  final pulumi.Input<String?>? remoteSubscriptionId,

  /// Requirement ID of the connection
  final pulumi.Input<String?>? requirementId,

  /// The schema URIs for this connection
  final pulumi.Input<List<String>?>? schemaUris,

  /// The schemas for this connection
  final pulumi.Input<List<SchemaResponse>?>? schemas,

  /// The secondary contacts for this connection request
  final pulumi.Input<List<String>?>? secondaryContacts,

  /// Status of the connection
  required final pulumi.Input<String> status,

  /// Reason for status
  required final pulumi.Input<String> statusReason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approver': approver,
      'dateSubmitted': dateSubmitted,
      'direction': ?direction,
      'flowTypes': ?flowTypes,
      'justification': ?justification,
      'linkStatus': linkStatus,
      'linkedConnectionId': linkedConnectionId,
      'pin': ?pin,
      'pipeline': pipeline,
      'policies': ?policies,
      'primaryContact': ?primaryContact,
      'provisioningState': provisioningState,
      'remoteSubscriptionId': ?remoteSubscriptionId,
      'requirementId': ?requirementId,
      'schemaUris': ?schemaUris,
      'schemas':
          ?pulumi.Input.mapOptionalInputValue<
            List<SchemaResponse>,
            List<Map<String, dynamic>>
          >(
            schemas,
            (value) =>
                pulumi.Input.encodeList<SchemaResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'secondaryContacts': ?secondaryContacts,
      'status': status,
      'statusReason': statusReason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approver: pulumi.decodeInput(map['approver'], pulumi.decodeString),
      dateSubmitted: pulumi.decodeInput(
        map['dateSubmitted'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      flowTypes: pulumi.decodeOptionalInput(
        map['flowTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      justification: pulumi.decodeOptionalInput(
        map['justification'],
        pulumi.decodeString,
      ),
      linkStatus: pulumi.decodeInput(map['linkStatus'], pulumi.decodeString),
      linkedConnectionId: pulumi.decodeInput(
        map['linkedConnectionId'],
        pulumi.decodeString,
      ),
      pin: pulumi.decodeOptionalInput(map['pin'], pulumi.decodeString),
      pipeline: pulumi.decodeInput(map['pipeline'], pulumi.decodeString),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      primaryContact: pulumi.decodeOptionalInput(
        map['primaryContact'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      remoteSubscriptionId: pulumi.decodeOptionalInput(
        map['remoteSubscriptionId'],
        pulumi.decodeString,
      ),
      requirementId: pulumi.decodeOptionalInput(
        map['requirementId'],
        pulumi.decodeString,
      ),
      schemaUris: pulumi.decodeOptionalInput(
        map['schemaUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      schemas: pulumi.decodeOptionalInput(
        map['schemas'],
        (value) => pulumi.decodeObjectList(value, SchemaResponse.fromMap),
      ),
      secondaryContacts: pulumi.decodeOptionalInput(
        map['secondaryContacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeInput(
        map['statusReason'],
        pulumi.decodeString,
      ),
    );
  }
}
