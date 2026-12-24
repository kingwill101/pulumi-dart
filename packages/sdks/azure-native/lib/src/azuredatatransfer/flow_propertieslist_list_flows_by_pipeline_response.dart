// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_flow_options_response.dart';
import 'messaging_options_response.dart';
import 'schema_response.dart';
import 'selected_resource_response.dart';
import 'stream_source_addresses_response.dart';

/// Properties of flow
class const FlowPropertieslistListFlowsByPipelineResponse({
  /// The API Flow configuration options for Azure Data Transfer API Flow type.
  final pulumi.Input<ApiFlowOptionsResponse?>? apiFlowOptions,

  /// The connection associated with this flow
  final pulumi.Input<SelectedResourceResponse?>? connection,

  /// Event Hub Consumer Group
  final pulumi.Input<String?>? consumerGroup,

  /// The URI to the customer managed key for this flow
  final pulumi.Input<String?>? customerManagedKeyVaultUri,

  /// Type of data to transfer via the flow. The property has reached end of life support starting version 2025-05-30-preview. Please create and use a FlowProfile resource instead.
  final pulumi.Input<String?>? dataType,

  /// The destination endpoint ports of the stream
  final pulumi.Input<List<double>?>? destinationEndpointPorts,

  /// The destination endpoints of the stream
  final pulumi.Input<List<String>?>? destinationEndpoints,

  /// Event Hub ID
  final pulumi.Input<String?>? eventHubId,

  /// Dataflow GUID associated with this flow
  required final pulumi.Input<String> flowId,

  /// The flow type for this flow. The property has reached end of life support starting version 2025-05-30-preview. Please create and use a FlowProfile resource instead.
  final pulumi.Input<String?>? flowType,

  /// Force disablement status of the current flow
  required final pulumi.Input<List<String>> forceDisabledStatus,

  /// URI to a Key Vault Secret containing a SAS token.
  final pulumi.Input<String?>? keyVaultUri,

  /// Link status of the current flow
  required final pulumi.Input<String> linkStatus,

  /// Resource ID of the linked flow
  required final pulumi.Input<String> linkedFlowId,

  /// The messaging options for this flow
  final pulumi.Input<MessagingOptionsResponse?>? messagingOptions,

  /// The passphrase used for SRT streams (non-secret)
  final pulumi.Input<String?>? passphrase,

  /// The policies for this flow. The property has reached end of life support starting version 2025-05-30-preview. Please create and use a FlowProfile resource instead.
  final pulumi.Input<List<String>?>? policies,

  /// Provisioning state of the flow
  required final pulumi.Input<String> provisioningState,

  /// The selected schema for this flow. The property has reached end of life support starting version 2025-05-30-preview. Please create and use a FlowProfile resource instead.
  final pulumi.Input<SchemaResponse?>? schema,

  /// Service Bus Queue ID
  final pulumi.Input<String?>? serviceBusQueueId,

  /// The source IP address and CIDR ranges of the stream
  final pulumi.Input<StreamSourceAddressesResponse?>? sourceAddresses,

  /// Status of the current flow
  final pulumi.Input<String?>? status,

  /// Storage Account ID
  final pulumi.Input<String?>? storageAccountId,

  /// Storage Account
  final pulumi.Input<String?>? storageAccountName,

  /// Storage Container Name
  final pulumi.Input<String?>? storageContainerName,

  /// Storage Table Name
  final pulumi.Input<String?>? storageTableName,

  /// The flow stream identifier
  final pulumi.Input<String?>? streamId,

  /// The latency of the stream in milliseconds
  final pulumi.Input<double?>? streamLatency,

  /// The protocol of the stream
  final pulumi.Input<String?>? streamProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiFlowOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ApiFlowOptionsResponse,
            Map<String, dynamic>
          >(apiFlowOptions, (value) => value.toMap()),
      'connection':
          ?pulumi.Input.mapOptionalInputValue<
            SelectedResourceResponse,
            Map<String, dynamic>
          >(connection, (value) => value.toMap()),
      'consumerGroup': ?consumerGroup,
      'customerManagedKeyVaultUri': ?customerManagedKeyVaultUri,
      'dataType': ?dataType,
      'destinationEndpointPorts': ?destinationEndpointPorts,
      'destinationEndpoints': ?destinationEndpoints,
      'eventHubId': ?eventHubId,
      'flowId': flowId,
      'flowType': ?flowType,
      'forceDisabledStatus': forceDisabledStatus,
      'keyVaultUri': ?keyVaultUri,
      'linkStatus': linkStatus,
      'linkedFlowId': linkedFlowId,
      'messagingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            MessagingOptionsResponse,
            Map<String, dynamic>
          >(messagingOptions, (value) => value.toMap()),
      'passphrase': ?passphrase,
      'policies': ?policies,
      'provisioningState': provisioningState,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            SchemaResponse,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'serviceBusQueueId': ?serviceBusQueueId,
      'sourceAddresses':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceAddressesResponse,
            Map<String, dynamic>
          >(sourceAddresses, (value) => value.toMap()),
      'status': ?status,
      'storageAccountId': ?storageAccountId,
      'storageAccountName': ?storageAccountName,
      'storageContainerName': ?storageContainerName,
      'storageTableName': ?storageTableName,
      'streamId': ?streamId,
      'streamLatency': ?streamLatency,
      'streamProtocol': ?streamProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiFlowOptions: pulumi.decodeOptionalObjectInput(
        map['apiFlowOptions'],
        ApiFlowOptionsResponse.fromMap,
      ),
      connection: pulumi.decodeOptionalObjectInput(
        map['connection'],
        SelectedResourceResponse.fromMap,
      ),
      consumerGroup: pulumi.decodeOptionalInput(
        map['consumerGroup'],
        pulumi.decodeString,
      ),
      customerManagedKeyVaultUri: pulumi.decodeOptionalInput(
        map['customerManagedKeyVaultUri'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      destinationEndpointPorts: pulumi.decodeOptionalInput(
        map['destinationEndpointPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      destinationEndpoints: pulumi.decodeOptionalInput(
        map['destinationEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      eventHubId: pulumi.decodeOptionalInput(
        map['eventHubId'],
        pulumi.decodeString,
      ),
      flowId: pulumi.decodeInput(map['flowId'], pulumi.decodeString),
      flowType: pulumi.decodeOptionalInput(
        map['flowType'],
        pulumi.decodeString,
      ),
      forceDisabledStatus: pulumi.decodeInput(
        map['forceDisabledStatus'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      linkStatus: pulumi.decodeInput(map['linkStatus'], pulumi.decodeString),
      linkedFlowId: pulumi.decodeInput(
        map['linkedFlowId'],
        pulumi.decodeString,
      ),
      messagingOptions: pulumi.decodeOptionalObjectInput(
        map['messagingOptions'],
        MessagingOptionsResponse.fromMap,
      ),
      passphrase: pulumi.decodeOptionalInput(
        map['passphrase'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        SchemaResponse.fromMap,
      ),
      serviceBusQueueId: pulumi.decodeOptionalInput(
        map['serviceBusQueueId'],
        pulumi.decodeString,
      ),
      sourceAddresses: pulumi.decodeOptionalObjectInput(
        map['sourceAddresses'],
        StreamSourceAddressesResponse.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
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
      storageTableName: pulumi.decodeOptionalInput(
        map['storageTableName'],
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
        pulumi.decodeString,
      ),
    );
  }
}
