// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'messaging_options.dart';
import 'schema.dart';
import 'selected_resource.dart';
import 'stream_source_addresses.dart';

/// Properties of flow
class const FlowProperties({
  /// The connection associated with this flow
  final pulumi.Input<SelectedResource?>? connection,

  /// The URI to the customer managed key for this flow
  final pulumi.Input<String?>? customerManagedKeyVaultUri,

  /// Transfer Storage Blobs or Tables
  final pulumi.Input<dynamic>? dataType,

  /// The destination endpoint ports of the stream
  final pulumi.Input<List<double>?>? destinationEndpointPorts,

  /// The destination endpoints of the stream
  final pulumi.Input<List<String>?>? destinationEndpoints,

  /// The flow type for this flow
  final pulumi.Input<dynamic>? flowType,

  /// AME, PME, or TORUS only! AKV Chain Containing SAS Token
  final pulumi.Input<String?>? keyVaultUri,

  /// The messaging options for this flow
  final pulumi.Input<MessagingOptions?>? messagingOptions,

  /// The passphrase used for SRT streams
  final pulumi.Input<String?>? passphrase,

  /// The policies for this flow
  final pulumi.Input<List<String>?>? policies,

  /// The selected schema for this flow
  final pulumi.Input<Schema?>? schema,

  /// Service Bus Queue ID
  final pulumi.Input<String?>? serviceBusQueueId,

  /// The source IP address and CIDR ranges of the stream
  final pulumi.Input<StreamSourceAddresses?>? sourceAddresses,

  /// Status of the current flow
  final pulumi.Input<dynamic>? status,

  /// Storage Account ID
  final pulumi.Input<String?>? storageAccountId,

  /// Storage Account
  final pulumi.Input<String?>? storageAccountName,

  /// Storage Container Name
  final pulumi.Input<String?>? storageContainerName,

  /// The flow stream identifier
  final pulumi.Input<String?>? streamId,

  /// The latency of the stream in milliseconds
  final pulumi.Input<double?>? streamLatency,

  /// The protocol of the stream
  final pulumi.Input<dynamic>? streamProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connection':
          ?pulumi.Input.mapOptionalInputValue<
            SelectedResource,
            Map<String, dynamic>
          >(connection, (value) => value.toMap()),
      'customerManagedKeyVaultUri': ?customerManagedKeyVaultUri,
      'dataType': ?dataType,
      'destinationEndpointPorts': ?destinationEndpointPorts,
      'destinationEndpoints': ?destinationEndpoints,
      'flowType': ?flowType,
      'keyVaultUri': ?keyVaultUri,
      'messagingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            MessagingOptions,
            Map<String, dynamic>
          >(messagingOptions, (value) => value.toMap()),
      'passphrase': ?passphrase,
      'policies': ?policies,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<Schema, Map<String, dynamic>>(
            schema,
            (value) => value.toMap(),
          ),
      'serviceBusQueueId': ?serviceBusQueueId,
      'sourceAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceAddresses,
            Map<String, dynamic>
          >(sourceAddresses, (value) => value.toMap()),
      'status': ?status,
      'storageAccountId': ?storageAccountId,
      'storageAccountName': ?storageAccountName,
      'storageContainerName': ?storageContainerName,
      'streamId': ?streamId,
      'streamLatency': ?streamLatency,
      'streamProtocol': ?streamProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connection: pulumi.decodeOptionalObjectInput(
        map['connection'],
        SelectedResource.fromMap,
      ),
      customerManagedKeyVaultUri: pulumi.decodeOptionalInput(
        map['customerManagedKeyVaultUri'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(map['dataType'], (value) => value),
      destinationEndpointPorts: pulumi.decodeOptionalInput(
        map['destinationEndpointPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      destinationEndpoints: pulumi.decodeOptionalInput(
        map['destinationEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      flowType: pulumi.decodeOptionalInput(map['flowType'], (value) => value),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      messagingOptions: pulumi.decodeOptionalObjectInput(
        map['messagingOptions'],
        MessagingOptions.fromMap,
      ),
      passphrase: pulumi.decodeOptionalInput(
        map['passphrase'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      schema: pulumi.decodeOptionalObjectInput(map['schema'], Schema.fromMap),
      serviceBusQueueId: pulumi.decodeOptionalInput(
        map['serviceBusQueueId'],
        pulumi.decodeString,
      ),
      sourceAddresses: pulumi.decodeOptionalObjectInput(
        map['sourceAddresses'],
        StreamSourceAddresses.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeOptionalInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
      streamId: pulumi.decodeOptionalInput(
        map['streamId'],
        pulumi.decodeString,
      ),
      streamLatency: pulumi.decodeOptionalInput(
        map['streamLatency'],
        pulumi.decodeNumber,
      ),
      streamProtocol: pulumi.decodeOptionalInput(
        map['streamProtocol'],
        (value) => value,
      ),
    );
  }
}
