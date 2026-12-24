// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema.dart';

/// Properties of connection
class const ConnectionProperties({
  /// Direction of data movement
  final pulumi.Input<dynamic>? direction,

  /// The flow types being requested for this connection
  final pulumi.Input<List<dynamic>?>? flowTypes,

  /// Justification for the connection request
  final pulumi.Input<String?>? justification,

  /// PIN to link requests together
  final pulumi.Input<String?>? pin,

  /// Pipeline to use to transfer data
  required final pulumi.Input<String> pipeline,

  /// The policies for this connection
  final pulumi.Input<List<String>?>? policies,

  /// The primary contact for this connection request
  final pulumi.Input<String?>? primaryContact,

  /// Subscription ID to link cloud subscriptions together
  final pulumi.Input<String?>? remoteSubscriptionId,

  /// Requirement ID of the connection
  final pulumi.Input<String?>? requirementId,

  /// The schema URIs for this connection
  final pulumi.Input<List<String>?>? schemaUris,

  /// The schemas for this connection
  final pulumi.Input<List<Schema>?>? schemas,

  /// The secondary contacts for this connection request
  final pulumi.Input<List<String>?>? secondaryContacts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'flowTypes': ?flowTypes,
      'justification': ?justification,
      'pin': ?pin,
      'pipeline': pipeline,
      'policies': ?policies,
      'primaryContact': ?primaryContact,
      'remoteSubscriptionId': ?remoteSubscriptionId,
      'requirementId': ?requirementId,
      'schemaUris': ?schemaUris,
      'schemas':
          ?pulumi.Input.mapOptionalInputValue<
            List<Schema>,
            List<Map<String, dynamic>>
          >(
            schemas,
            (value) => pulumi.Input.encodeList<Schema, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'secondaryContacts': ?secondaryContacts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(map['direction'], (value) => value),
      flowTypes: pulumi.decodeOptionalInput(
        map['flowTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      justification: pulumi.decodeOptionalInput(
        map['justification'],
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
        (value) => pulumi.decodeObjectList(value, Schema.fromMap),
      ),
      secondaryContacts: pulumi.decodeOptionalInput(
        map['secondaryContacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
