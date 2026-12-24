// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_response.dart';
import 'system_data_response.dart';

/// Pending connection object
class const PendingConnectionResponse({
  /// Approver of this connection request
  required final pulumi.Input<String> approver,

  /// The timestamp that this connection request was submitted at
  required final pulumi.Input<String> dateSubmitted,

  /// Direction of data movement
  final pulumi.Input<String?>? direction,

  /// The flow types being requested for this connection
  final pulumi.Input<List<String>?>? flowTypes,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  required final pulumi.Input<String> id,

  /// Justification for the connection request
  final pulumi.Input<String?>? justification,

  /// Link status of the current connection
  required final pulumi.Input<String> linkStatus,

  /// Resource ID of the linked connection
  required final pulumi.Input<String> linkedConnectionId,

  /// The geo-location where the resource lives
  required final pulumi.Input<String> location,

  /// The name of the resource
  required final pulumi.Input<String> name,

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

  /// Subscription ID of the pending connection.
  required final pulumi.Input<String> subscriptionId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approver': approver,
      'dateSubmitted': dateSubmitted,
      'direction': ?direction,
      'flowTypes': ?flowTypes,
      'id': id,
      'justification': ?justification,
      'linkStatus': linkStatus,
      'linkedConnectionId': linkedConnectionId,
      'location': location,
      'name': name,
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
      'subscriptionId': subscriptionId,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'type': type,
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
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      justification: pulumi.decodeOptionalInput(
        map['justification'],
        pulumi.decodeString,
      ),
      linkStatus: pulumi.decodeInput(map['linkStatus'], pulumi.decodeString),
      linkedConnectionId: pulumi.decodeInput(
        map['linkedConnectionId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
